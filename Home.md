<a href="./LICENSE"> <img src="./public-domain.svg" alt="Public Domain"
align="right" width="20%" height="auto"/> </a>

Welcome to the modern-java-practices wiki!

This is presently a work in progress as I break up the huge
[`README.md`](https://github.com/binkley/modern-java-practices/blob/master/README.md)
into separate wiki pages (11k words and counting).

> [!NOTE]
> Some hints on leveraging GitHub wikis for code projects:
> https://github.com/binkley/wiki-docs.
> This applies not just to _wiki pages_ but also to your `README.md`:
> you can apply all formatting rules for wikis to your "front door" for your
> projects.

---

<a title="Changes">
<img src="changes.png" alt="Changes" align="right" width="20%" height="auto"/>
</a>

## Recent significant changes

> [!IMPORTANT]
> I'm summarizing changes but without links to commits, and that does not help
> the reader.
> **TODO** Add commit links for each significant change pointing out which
> _last_ commit did not require the change.

> [!TIP]
> Programming is a lot about moving fast, and documentation might lag.
> I find it successful with delivery teams to include a "task" for a given
> features (how you do this depends on the tech for your card/task tracking) to
> include updating your documentation.

- **IN PROGRESS**: Move sections from `README.md` to the GitHub wiki.
  This is for breaking up an overlong (11k words) README into digestible
  sections.
- Batect: Remove support for Batect as the author has archived that project.
  Please use _Earthly_ for local containerized builds.
  I'll be researching other options, and updating to show those and examples.
  Advice remains the same: Run your local build in a container for
  reproducibility, and have CI do the same to exactly repeat your local
  builds.
- This project uses JDK 21.
  Here is [the previous commit using JDK 17](https://github.com/binkley/modern-java-practices/commit/039f6f45fade51da0c548bf5d61b8013423ab8b9)
- Gradle: build with Gradle 8.x.
- Gradle: remove use of `testsets` plugin for integration testing in favor of
  native Gradle.
  This is in support of Gradle 8 and may be helpful in seeing changes you need
  for Gradle 8 support.
