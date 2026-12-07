# Gillisd Tap-gnu

## How do I install packages?

`brew install gillisd/tap-gnu/<package>`

You can also run `brew tap gillisd/tap-gnu` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "gillisd/tap-gnu"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
