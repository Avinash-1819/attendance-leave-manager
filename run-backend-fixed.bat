@echo off
echo ========================================
echo Starting Attendance Management Backend
echo ========================================
echo.
echo Setting up Java environment...
set "JAVA_HOME=C:\Program Files\Java\jdk-24"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo JAVA_HOME is set to: %JAVA_HOME%
echo.
echo Compiling and starting Spring Boot application...
echo Backend will be available at: http://localhost:8080
echo H2 Database Console: http://localhost:8080/h2-console
echo.
echo Press Ctrl+C to stop the server
echo.

mvn clean spring-boot:run

echo.
echo Backend stopped.
pause