## Use static code analysis

### Checkstyle

With Java, one needs to rely on external tooling for linting. The most popular
choice is:

* [CheckStyle](https://checkstyle.sourceforge.io/)
    * [Gradle plugin](https://docs.gradle.org/current/userguide/checkstyle_plugin.html)
    * [Maven plugin](https://maven.apache.org/plugins/maven-checkstyle-plugin/index.html)

However, Checkstyle will not auto-format code for you. For auto-formatting,
consider, depending on your team preferences, any of these build plugins:

* [Spotless](https://github.com/diffplug/spotless) &mdash; Focus on Google style
  guides for Java. For Gradle, use the `spotlessApply` task to reformat; for
  Maven use the `spotless:apply` goal to reformat. It supports _many_
  source languages, not just Java
* [Rewrite](https://github.com/openrewrite/rewrite) &mdash; General framework
  for transforming source code with many extensions and plugins for different
  languages and frameworks. For Gradle, see
  [Rewrite for Gradle](https://github.com/openrewrite/rewrite-gradle-plugin)
  with a focus on SUN style guides for Java; for Maven, see
  [Rewrite for Maven](https://docs.openrewrite.org/java/checkstyle) with a focus
  on SUN style guides for Java

For your editor, consider the sample
[.editorconfig](https://github.com/binkley/modern-java-practices/blob/master/.editorconfig)
file in this project.
It is respected by IntelliJ and many other code editors.  
(The sample uses 80-character line limits as IBM and Hollerith punch cards
intended, and helpful for speed readers of code.
A point worthy of team discussion.)

The demonstration projects assume checkstyle configuration at
[`config/checkstyle/checkstyle.xml`](https://github.com/binkley/modern-java-practices/blob/master/config/checkstyle/checkstyle.xml)
This is the default location for Gradle, and configured for Maven in the
project.

The Checkstyle configuration used is stock
[`sun_checks.xml`](https://github.com/checkstyle/checkstyle/blob/master/src/main/resources/sun_checks.xml)
(this is SUN default style for Java) with the addition of support for
`@SuppressWarnings(checkstyle:...)`. Note that this format is _overly
aggressive_ for Javadocs, and needs tweaking for most projects. See comments
in `build.gradle` about SUN _vs_ Google styles for Java.

### Spotbugs

_Static code analysis_ is important in your build. This is analysis of your
source and compiled bytecode which finds known
[issues](https://spotbugs.readthedocs.io/en/latest/bugDescriptions.html)
ranging among other things:

* Idioms that your team finds poor or hard to read
* Dangerous anti-patterns (_eg_, missing `null` checks in Java; your language
  may aid you in this, _eg_, Kotlin or Scala)
* Insecure code (see [Shift security
  left](https://github.com/binkley/modern-java-practices/wiki/Shift-security-left))
* Use of outdated code patterns (_eg_, Java 5 patterns might be better expressed
  with Java 21 improvements)
* [Fail your 
  build](https://spotbugs.github.io/spotbugs-maven-plugin/examples/violationChecking.html)
  if issues are detected

The Gradle and Maven demonstration builds use these to help you:

* [PMD](https://pmd.github.io/latest/)
* [SpotBugs](https://spotbugs.github.io/)

And use the [Find Security Bugs](https://find-sec-bugs.github.io/) extension
for [Spotbugs](https://spotbugs.github.io/).

* CPD for Gradle &mdash; see https://github.com/aaschmid/gradle-cpd-plugin. CPD
  works for MavenA

#### Security

SpotBugs uses an outdated version of
[BCEL](https://commons.apache.org/proper/commons-bcel/).
There is a [CVE](https://nvd.nist.gov/vuln/detail/CVE-2022-42920)
(vulnerability) aginst BCEL that is resolved, however SpotBugs uses a version
of BCEL prior to the fix.
This project uses a forced update of BCEL for SpotBugs, however that breaks
the plugin (Gradle and Maven).

#### Tips

* Edit
  [`config/pmd/custom-rules.xml`](https://github.com/binkley/modern-java-practices/blob/master/config/pmd/custom-rules.xml)
  to adjust how PMD reviews your code (the sample in this project is from the
  PMD website.)
* To open the report for Spotbugs, build locally and use the
  `<project root>/build/reports/spotbugs/` (Gradle) or
  `<project root>/target/site/` (Maven) path.
  Run `./mvnw site` for the latter.
  The path shown in a Docker build is relative to the interior of the container
* To open the report for PMD, build locally and use the
  `<project root>/build/reports/pmd/` (Gradle) or
  `<project root/target/site/` (Maven) path.
  The path shown in a Docker build is relative to the interior of the container

### Modernizer

Another static code analysis tool is _Modernizer_ to check of use of obsolete
APIs and types; this is related to but not identical to _deprecated_ APIs. An
example is moving to the JDK's `Objects.equals` from Guava's `Objects.equal`.

Note that Modernizer works at the bytecode level (not source code), so is
suitable for any JVM language, not just Java.

* [Gradle plugin](https://github.com/andygoossens/gradle-modernizer-plugin)
* [Maven plugin](https://github.com/gaul/modernizer-maven-plugin)
