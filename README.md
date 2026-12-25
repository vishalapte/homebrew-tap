# homebrew-tap

Homebrew formulas for vishalapte's tools, one file per tool in `Formula/`.

Homebrew 7 loads a third-party tap only after you trust it, once per machine:

```
brew tap vishalapte/tap
brew trust --tap vishalapte/tap
```

Then:

```
brew install vishalapte/tap/wicket          # public
brew install --HEAD vishalapte/tap/gantry   # private repo: needs read access and your SSH key
gantry-install --agent <name>               # gantry only: wires it into ~/.claude, ~/.codex, ~/.pi
```

A release of a tool changes two lines in its formula: `url` and `sha256`.
