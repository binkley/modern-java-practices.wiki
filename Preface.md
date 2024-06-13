<a href="https://modernagile.org/" title="Modern Agile">
<img src="./img/modern-agile-wheel-english.png" alt="Modern Agile"
align="right" width="20%" height="auto"/>
</a>

What is this book about?

Essentially we as authors want to _make you awesome_.
For software developers that means you have _condidence_ in solutions you
deploy.

So this project suggests **Principles**:

- _Confidence_ that what you build locally will be the same in shared builds
  such as devops platforms like ADO, GitHub, GitLabs, etc.
- You can safely move work to production.
- Work is _automated_ so you do not repeat yourself or frequently reedit.
- You consider work to be _reliable_: avoid problems of "it works on my
  machine".
- Your local code is nice and sensible, and you are proud to share with
  your team or others following mutual agreements.
- The "developer experience" is good for you and teammates: builds are quick,
  and give you helpful information.

To summarize practice techiques:
- The _pipeline_ is your whole build from local development to remote devops
  systems, that is, _CI_ (ADO, GitHub, GitLab, etc).
- Good builds should be identical between local builds and CI to give you
  _confidence_, and help you find problems early.
  This is _containerized builds_.
- Keep code fluent and clean: focus builds on _developer experience_ and
  _confidence_.
  The local and CI builds should help you.
  Clean builds help you work on true problems and avoid rabbit holes.
