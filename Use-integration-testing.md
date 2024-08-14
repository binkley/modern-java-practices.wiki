# Use integration testing

When we discuss "integration testing", we mean something beyond unit testing.
Your team may call it by another name.

In general this means running your application&mdash;possibly with [fakes,
stubs, mocks, spies, dummies, or
doubles](http://xunitpatterns.com/Mocks,%20Fakes,%20Stubs%20and%20Dummies.html)&mdash;for
external dependencies (databases, remote REST calls, other services, the
file system, _etc_), and running tests against **higher-level functionality**
in your program (think "frontdoor" calls into your code) but _not_ starting up
external dependencies themselves, or calling to existing running services.

Think of **CI**: "integration tests" are those which do _not_ need your CI to
provide other services.
Contrast this with _System Testing_ which involves live tests against external
systems.
Both are valuable: but your development goes faster when local testing can
rely on substitions ("mocks") for remote resources.

An example is testing `STDOUT` and `STDERR` for a command-line application.
(If you are in Spring Framework/Boot-land, use controller tests for your REST
services.)

Unlike `src/main` and `src/test`, there is no generally agreed convention for
where to put integration tests.
This project keeps integration tests in `src/integrationTest` for simplicity
of presentation, and they are named "\*IT.java".
(The choice of test file name is dependent on project.)
This pattern is represented in `build.gradle` and `pom.xml`.
Maven projects may prefer `src/it`.

If you'd like to keep your integration tests in a separate source root from unit
tests, consider these plugins:

* For Gradle, use [native Gradle to add new test
**Caution**: This project _duplicates_
[`ApplicationIT.java`](./src/test/java/demo/ApplicationIT.java) and
[`ApplicationTest.java`](./src/integrationTest/java/demo/ApplicationTest.java)
reflecting the split in philosophy between Gradle and Maven for integration
tests. Clearly in a production project, you would have only one of these.  sets](https://docs.gradle.org/current/userguide/java_testing.html#sec:configuring_java_integration_tests).
  (Previous versions of this project used the excellent
  [`testsets` plugin](https://github.com/unbroken-dome/gradle-testsets-plugin),
  however, it does not support Gradle 8)
* For Maven, use
  the [Maven Failsafe Plugin](https://maven.apache.org/failsafe/maven-failsafe-plugin/)

**Caution**: This project _duplicates_
[`ApplicationIT.java`](https://github.com/binkley/modern-java-practices/blob/master/src/test/java/demo/ApplicationIT.java)
and
[`ApplicationTest.java`](https://github.com/binkley/modern-java-practices/blob/master/src/integrationTest/java/demo/ApplicationTest.java)
reflecting the split in philosophy between Gradle and Maven for integration
tests.
Clearly in a production project, you would have only one of these.

## Tips

* For Maven projects, Apache maintains Failsafe and Surefire plugins as a pair,
  and share the same version numbers.
  This project uses a shared `maven-testing-plugins.version` property
* Baeldung
  has [a good introduction article](https://www.baeldung.com/maven-failsafe-plugin)
  on Maven Failsafe

## Going further

**TODO: Placeholder section**
