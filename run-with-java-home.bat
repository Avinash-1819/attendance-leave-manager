@echo off
set "JAVA_HOME=C:\Program Files\Java\jdk-24"
set "PATH=%JAVA_HOME%\bin;%PATH%"
echo JAVA_HOME is set to: %JAVA_HOME%
echo Starting Spring Boot application...
mvn spring-boot:run
pause