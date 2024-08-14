# Commits

Have you looked at a PR on a project that long, complex, and touched many
files?
I'm not a fan of reviewing these, and I suspect you aren't either.

For projects I'm on, I want commits like this:
- **Small** &mdash; I can carry context in my head, and understand the change
- A good commit message &mdash; should:
   - Follow standard Git recommendations.
     One of many examples is from [Toni Cardina
     Bardos](https://gist.github.com/tonibardina/9290fbc7d605b4f86919426e614fe692)
     who summarizes common advice.
     See the [official Git
     documentation](https://git-scm.com/docs/git-commit#_discussion).
     This is a good discussion with contributors to your project
   - Be sensible for others<br>
     <a href="https://xkcd.com/1296/">
     <img src="./img/git-commit.png" alt="Git Commit" align="center" width="20%" height="auto"/>
     </a>
- Be able to easily check the build pipeline for _every_ commit

## Tips

* For command-line commits, out-of-the-box `vim` does very well when opened
  with a simple `git commit`.
  When in "visual" (full terminal) mode, `vim` colorizes for you when you
  break recommendations on formatting for a commit message.

## Going further

**TODO: Placeholder section**
