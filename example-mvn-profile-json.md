```json
{
  "name": "Modern Java/JVM build practices",
  "profile_name": "",
  "time": "10040 ms",
  "goals": "verify",
  "date": "2024/05/31 09:14:37",
  "parameters": "{}",
  "projects": [
    {
      "project": "Modern Java/JVM build practices",
      "time": "10021 ms",
      "mojos": [
        {
          "mojo": "org.owasp:dependency-check-maven:9.2.0:check {execution: default}",
          "time": "2272 ms"
        },
        {
          "mojo": "com.github.spotbugs:spotbugs-maven-plugin:4.8.5.0:spotbugs {execution: spotbugs}",
          "time": "2197 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-surefire-plugin:3.2.5:test {execution: default-test}",
          "time": "1250 ms"
        },
        {
          "mojo": "org.pitest:pitest-maven:1.16.1:mutationCoverage {execution: mutation-testing}",
          "time": "947 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-pmd-plugin:3.22.0:pmd {execution: pmd}",
          "time": "927 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-failsafe-plugin:3.2.5:integration-test {execution: default}",
          "time": "512 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-checkstyle-plugin:3.3.1:check {execution: validate}",
          "time": "436 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-jdeps-plugin:3.1.2:jdkinternals {execution: default}",
          "time": "354 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-assembly-plugin:3.7.1:single {execution: default}",
          "time": "287 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-jdeps-plugin:3.1.2:test-jdkinternals {execution: default}",
          "time": "227 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-jar-plugin:3.4.1:jar {execution: default-jar}",
          "time": "76 ms"
        },
        {
          "mojo": "org.jacoco:jacoco-maven-plugin:0.8.12:report {execution: coverage-report}",
          "time": "72 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-enforcer-plugin:3.5.0:enforce {execution: default}",
          "time": "68 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-compiler-plugin:3.13.0:compile {execution: default-compile}",
          "time": "47 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-pmd-plugin:3.22.0:cpd {execution: cpd}",
          "time": "42 ms"
        },
        {
          "mojo": "org.jacoco:jacoco-maven-plugin:0.8.12:prepare-agent {execution: prepare-coverage}",
          "time": "38 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-resources-plugin:3.3.1:resources {execution: default-resources}",
          "time": "30 ms"
        },
        {
          "mojo": "com.github.spotbugs:spotbugs-maven-plugin:4.8.5.0:check {execution: default}",
          "time": "20 ms"
        },
        {
          "mojo": "org.gaul:modernizer-maven-plugin:2.9.0:modernizer {execution: default}",
          "time": "17 ms"
        },
        {
          "mojo": "org.jacoco:jacoco-maven-plugin:0.8.12:check {execution: check-coverage}",
          "time": "16 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-failsafe-plugin:3.2.5:verify {execution: default}",
          "time": "14 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-compiler-plugin:3.13.0:testCompile {execution: default-testCompile}",
          "time": "5 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-resources-plugin:3.3.1:testResources {execution: default-testResources}",
          "time": "1 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-pmd-plugin:3.22.0:check {execution: default}",
          "time": "1 ms"
        },
        {
          "mojo": "org.apache.maven.plugins:maven-pmd-plugin:3.22.0:cpd-check {execution: default}",
          "time": "0 ms"
        }
      ]
    }
  ]
}
```