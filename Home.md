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
<img src="./images/changes.png" alt="Changes"
align="right" width="20%" height="auto"/>
</a>

## Recent significant changes

- Batect: Remove support for Batect as the author has archived that project.
  Please use _Earthly_ for local containerized builds.
  Advice remains the same: Run your local build in a container for
  reproducibility, and have CI do the same to exactly repeat your local
  builds.
- Gradle: build with Gradle 8.x.
- Gradle: remove use of `testsets` plugin for integration testing in favor of
  native Gradle.
  This is in support of Gradle 8.
