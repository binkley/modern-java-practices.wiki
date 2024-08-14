<a href="https://modernagile.org/" title="Modern Agile">
<img src="./img/modern-agile-wheel-english.png" alt="Modern Agile"
align="right" width="20%" height="auto"/>
</a>

# Preface

## Why we wrote this book

The authors have long experience in the software industry, and have worked
with many companies from startups to huge industry leaders.
We want to share our experience with you.

A common theme with projects is getting a solid local build running, getting
that solidness into shared tooling, showing the results to others so they have
confidence in your work, and tackling how to implement "best practices" that
varies from each project.
Everyones needs for "best practices" means often bespoke means.

This book and its writing and example code focuses on JVM projects: what you
might use in your build for Java or Kotlin or Scala or related.
However, the principles are _independent_ of the code base: all code solutions
are interested in concerns such as security or quality.

What this book does not focus on are specific code solutions: we help you with
your local and CI build.
This helps you build your solution with _confidence_, and share that
confidence with others.

## What is this book about?

Essentially we as authors want to _make you awesome_.
For software developers that means you have _confidence_ in solutions you
deploy.

### Principles

- _Confidence_ that what you build locally will be the same in shared builds
  such as devops platforms like ADO, GitHub, GitLabs, etc.
  You can safely move work to production.
- Work is _automated_ so you do not repeat yourself or frequently edit.
  The build does a lot of work for you.
- You consider work to be _reliable_: avoid problems of "it works on my
  machine".
  When you push to CI or deploy, you do not expect surprises.
- The _developer experience_ is good for you and teammates: builds are quick,
  and give you helpful information.
  Your local code is nice and sensible following mutual agreements (when not
  solo).
  You are proud to share work.

Summarizing practice techniques supporting these:

- The _pipeline_ is your whole build from local development to remote devops
  systems, that is, _CI_ (ADO, GitHub, GitLab, etc).
- Good builds should be identical between local builds and CI to give you
  _confidence_, and help you find problems early.
  This is _containerized builds_.
- Keep code fluent and clean: focus builds on _developer experience_ and
  _confidence_.
  The local and CI builds should help you.
  Clean builds help you work on true problems and avoid rabbit holes.
