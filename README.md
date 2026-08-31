# homebrew-notmutt

Homebrew tap for [notmutt](https://github.com/fishman/notmutt), an async
terminal email client built on notmuch.

## Install

```sh
brew tap fishman/notmutt
brew install notmutt        # the full client (cgo, GPL-3.0)
brew install notmutt-cli    # the CLI-backend variant (Apache-2.0)
```

Both variants need `notmuch` at runtime (a dependency, installed
automatically) and a configured mail root. The project docs
([installation](https://github.com/fishman/notmutt/blob/master/docs/installation.md),
[usage](https://github.com/fishman/notmutt/blob/master/docs/usage.md)) cover
account setup and config.

## The two formulas

notmutt ships two binaries with different licenses (see
[docs/licensing.md](https://github.com/fishman/notmutt/blob/master/docs/licensing.md)):

| formula | build | backend | license |
| --- | --- | --- | --- |
| `notmutt` | cgo | in-process libnotmuch binding | GPL-3.0 |
| `notmutt-cli` | pure Go | notmuch CLI as a subprocess | Apache-2.0 |

The cgo formula links brew's libnotmuch (>= 0.40); the CLI variant just
calls the `notmuch` command. Pick the CLI variant if the GPL link boundary
matters to you; the feature surface is the same.

## OAuth accounts (Gmail, Outlook)

The sync and send tools (mbsync, msmtp) obtain OAuth2 tokens through
[oama](https://github.com/purpleidea/oama), the OAuth credential manager -
`PassCmd "oama access <account>"` for mbsync and
`passwordeval "oama access <account>"` for msmtp, both with `XOAUTH2`.
oama is not on Homebrew; install it from its
[GitHub releases](https://github.com/purpleidea/oama/releases), the AUR
(`oama-bin`), or `go install`. App passwords work the same way with
`PassCmd "echo ..."` - oama is just the reference command for the OAuth
shape.
