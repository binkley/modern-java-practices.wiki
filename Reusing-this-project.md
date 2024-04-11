<a href="https://github.com/binkley/modern-java-practices/fork" title="Reuse">
<img src="./reuse.png" alt="Reuse"
align="right" width="20%" height="auto"/>
</a>

## Reusing this project

Don't forget to [_fork
me_](https://github.com/binkley/modern-java-practices/fork) or _clone_ me! This
is [**Public Domain**](http://unlicense.org/) software: it is meant to be
reused by you however is sensible.
If you fork, take care that upstream pulls work; I'd like to [hear from
you](https://github.com/binkley/modern-java-practices/issues) if you have
trouble with forking.

Sensible approaches:

- Fork this project, and work from there, pulling down improvements (usually 
  version bumps on tools and dependencies)
- Clone this project to a new repository, and work from there. Manually pull 
  over improvements (there is [tooling to
  help](https://github.com/binkley/modern-java-practices#keep-plugins-and-dependencies-up-to-date))
- Read through this repository's code and changes, and update your own 
  repository by hand, useful for existing repositories

If you cloned this project as a starter, you may want to stay updated on
improvements:

```
git remote add upstream https://github.com/binkley/modern-java-practices.git
git fetch upstream
git merge master/upstream
```

Once you are happy with your project, you should think about removing the
upstream remote, and reviewing changes in this repository by hand.
Your decision might depend on what merge conflicts you encounter.

### Tips

* Before pulling from _upstream_ do [**clean
  up**](Use-gradle-or-maven#cleaning-up) your local build to avoid mixed
  results from different code versions.
  CI does not typically face this issue since it should start fresh each
  build.
* Consider [_Clone git repository without
  history?_](https://stackoverflow.com/questions/30001304/clone-git-repository-without-history)
  to start at the current tip of this project. For example, some images in
  `README.md` started overlarge in earlier versions, something you may not want
  in a clone.
* _Caution_: Not all the images used in `README.md` may be in the Public
  Domain (this is challenging to research). Use due diligence before sharing
  your clone, and other licenses may apply for these images in a global
  .context

### Irrelevant files

This project includes files which are helpful for maintaining itself, but may 
be irrelevant to you. Some, however, may prove helpful in specific contexts as 
noted:
- [`build-as-ci-does.sh`](https://github.com/binkley/modern-java-practices/blob/master/build-as-ci-does.sh)
  &mdash; Helpful when CI has steps that local developers do not, and you want
  to reproduce or explore locally a CI problem. The script should match the 
  actions your CI takes on pushes (this project uses GitHub actions).
- [`compare-tooling-versions.sh`](https://github.com/binkley/modern-java-practices/blob/master/compare-tooling-versions.sh)
  &mdash; If your project supports _both_ Gradle and Maven builds (unlikely),
  a quick way to look at dependency and plugin versions between the two.
  Note that the ouput needs _human_ reading: the same tool version may appear
  as different lines when comparing.
- [`coverage.sh`](https://github.com/binkley/modern-java-practices/blob/master/coverage.sh)
  Checks if the local code passes at given levels of code coverage.
  The script is focused on Maven, but with edits would do the same for Gradle.
  This supports the ["ratchet" pattern](https://github.com/binkley/modern-java-practices#leverage-unit-testing-and-coverage).
- [`run-with-gradle.sh`](https://github.com/binkley/modern-java-practices/blob/master/run-with-gradle.sh)
  &mdash; If you are a Gradle project, you will likely rename this to just
  `run` or similar.
- [`run-with-maven.sh`](https://github.com/binkley/modern-java-practices/blob/master/run-with-maven.sh)
  &mdash; If you are a Maven project, you will likely rename this to just
  `run` or similar.
