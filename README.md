# MediHome Hospital Management System

MediHome is a Java/JSP web application using Jakarta Servlets, MySQL, and Apache Tomcat.

## Requirements

- JDK 17 (install a JDK, not just a JRE)
- Apache Maven 3.9 or newer
- Apache Tomcat 10.1
- MySQL Server 8.x

After installing Java, open a new terminal and confirm `java -version` and `javac -version` work. Confirm Maven with `mvn -version`. If a command is not found, add that tool's `bin` folder to the Windows `PATH`, then reopen the terminal.

## Configure MySQL

1. Start the MySQL server.
2. In MySQL Workbench or the MySQL command line, run [`database/schema.sql`](database/schema.sql).
   For an existing database created with the earlier schema, run [`database/migrate_specialization.sql`](database/migrate_specialization.sql) once before deploying this version. It preserves each doctor's current specialization and converts the column to a foreign key.
3. `DBConnect.java` is configured for the TiDB Cloud `medihome` database. Set `DB_PASSWORD` in the environment used to start Tomcat. The password is intentionally not stored in source control.

## Build and run on Windows

Before starting Tomcat, configure `DB_PASSWORD` and the initial admin credentials
in its environment: `MEDIHOME_ADMIN_EMAIL` and `MEDIHOME_ADMIN_PASSWORD`. On the
first admin login, the application creates the initial account in the `admin`
table with a hashed password, provided the table has no admin account yet. After
that, admin login is checked against the database; changing the environment
variables does not change an existing account. Do not use a default or commit
these values to source control.

From this project directory, run:

```powershell
mvn clean package
```

Copy `target\medihome.war` into Tomcat's `webapps` folder, then start Tomcat with `bin\startup.bat`. Open `http://localhost:8080/medihome/` in a browser. Stop Tomcat with `bin\shutdown.bat`.

If Maven reports compilation errors, check that `mvn -version` shows JDK 17 and that dependencies can be downloaded. If the site loads but reports a database error, check that MySQL is running and the settings in `DBConnect.java` match your local MySQL account.

## Features

- Admin: doctor management, user and appointment lists, dashboard statistics
- Doctor: login and assigned patient appointments
- User: registration, login, appointment booking, and appointment history
