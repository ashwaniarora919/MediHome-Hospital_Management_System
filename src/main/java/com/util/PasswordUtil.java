package com.util;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public final class PasswordUtil {
	private static final int ITERATIONS = 210_000;
	private static final int KEY_LENGTH = 256;
	private static final int SALT_LENGTH = 16;
	private static final SecureRandom RANDOM = new SecureRandom();

	private PasswordUtil() { }

	public static String hash(String password) {
		byte[] salt = new byte[SALT_LENGTH];
		RANDOM.nextBytes(salt);
		byte[] derived = derive(password, salt, ITERATIONS);
		return "pbkdf2$" + ITERATIONS + "$" + Base64.getEncoder().encodeToString(salt)
				+ "$" + Base64.getEncoder().encodeToString(derived);
	}

	public static boolean verify(String password, String stored) {
		if (password == null || stored == null) return false;
		if (!stored.startsWith("pbkdf2$")) return MessageDigest.isEqual(
				password.getBytes(java.nio.charset.StandardCharsets.UTF_8),
				stored.getBytes(java.nio.charset.StandardCharsets.UTF_8));
		try {
			String[] parts = stored.split("\\$", -1);
			int iterations = Integer.parseInt(parts[1]);
			byte[] salt = Base64.getDecoder().decode(parts[2]);
			byte[] expected = Base64.getDecoder().decode(parts[3]);
			return MessageDigest.isEqual(expected, derive(password, salt, iterations));
		} catch (RuntimeException ex) {
			return false;
		}
	}

	public static boolean needsUpgrade(String stored) {
		return stored != null && !stored.startsWith("pbkdf2$");
	}

	private static byte[] derive(String password, byte[] salt, int iterations) {
		try {
			PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, KEY_LENGTH);
			try { return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded(); }
			finally { spec.clearPassword(); }
		} catch (Exception ex) {
			throw new IllegalStateException("Password hashing is unavailable", ex);
		}
	}
}
