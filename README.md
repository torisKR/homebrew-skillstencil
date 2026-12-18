# SkillStencil Homebrew tap

Install [SkillStencil](https://github.com/torisKR/skillstencil) on macOS:

```sh
brew install toriskr/skillstencil/skillstencil
skillstencil --version
```

Then open your project's folder and run `skillstencil`. Enter one rule, review the preview, and confirm only if it looks right.

Verified with an actual Homebrew install and test on Apple Silicon macOS 15. Intel Homebrew installation has not yet been verified.

The formula builds the [v0.3.0 source release](https://github.com/torisKR/skillstencil/releases/tag/v0.3.0) with Homebrew's Rust build dependency and verifies the source archive checksum. This tap does not distribute an unsigned standalone macOS binary.

Run `brew test toriskr/skillstencil/skillstencil` to check the installed executable. See the [project instructions](https://github.com/torisKR/skillstencil) for the command-line workflow and native agent integration.
