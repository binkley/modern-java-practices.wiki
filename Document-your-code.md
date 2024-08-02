<img src="./img/documentation.jpg" alt="Document your code" align="right" width="20%" height="auto"/>

## TODO
* Work is in progress for Gradle and Maven.
   See https://github.com/binkley/modern-java-practices/issues/604.

----

You do not just manage or work on code as an individual.
It is important to share API and code details to others.

Consider code documentation as a tool for sharing with others including:
- Onboarding new contributors to your project
- Sharing code internally for review or adoption
- Sharing code to the public (open source or perhaps business partners)
- Discussing code goals and APIs with manager roles

The goal is to document **your code API** for review, explanation, and
sharing.
Typically internal "business only" code is not documented but should be
self-explanatory through method and parameter naming.
However, shared (public) entries to a project should be well-documented:
saying too much in these kind of docs is better than saying too little, and
lessens under-informed conversations.

This project is JVM-based, so the tool of choice is
[Javadoc](https://www.oracle.com/technical-resources/articles/java/javadoc-tool.html).

> [!NOTE]
> Java 23+ [may offer Markdown](https://openjdk.org/jeps/467) as an
> alternative for current Javadoc format.
> Some other JVM languages provide this at present such as
> [Kotlin](https://kotlinlang.org/docs/kotlin-doc.html).

## Gradle

## Maven
