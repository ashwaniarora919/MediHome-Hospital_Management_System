package com.entity;

public class Doctor {

	private int id;
	private String fullName;
	private String email;
	private String password;
	private int specializationId;
	private String specializationName;

	public Doctor() {
	}

	public Doctor(String fullName, String email, String password, int specializationId) {
		this.fullName = fullName;
		this.email = email;
		this.password = password;
		this.specializationId = specializationId;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFullName() {
		return fullName;
	}

	public void setFullName(String fullName) {
		this.fullName = fullName;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public int getSpecializationId() {
		return specializationId;
	}

	public void setSpecializationId(int specializationId) {
		this.specializationId = specializationId;
	}

	public String getSpecializationName() {
		return specializationName;
	}

	public void setSpecializationName(String specializationName) {
		this.specializationName = specializationName;
	}

}
