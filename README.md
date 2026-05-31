# zim-tgo

> Open or create a tmux session for a project in `~/src/<name>`.

`$HARNESS` (default: `opencode`) is launched in window 0. A second shell window is created. Focus stays on window 0.

## Usage

```
tgo <project>
```

Attaches to an existing session or creates one for `~/src/<project>`.

### Session setup (`tgo-create`)

`tgo-create` is the idempotent session initializer. It can also be called directly:

```
tgo-create <session> [working_dir]
```

When run against any tmux session it ensures:

- window 0 exists, starts `$HARNESS` if the pane is idle (sitting at a shell prompt)
- window 1 exists
- window 0 is selected

## Install

### With zim

Add to your `~/.zimrc`:

```
zmodule rektide/zim-tgo
```

Then run `zimfw install`.

### Without zim

Requires [block-in-file](https://github.com/nickevan/block-in-file).

```
./install.sh
```

Injects a `# tgo start..end` block into `~/.zshrc`. Idempotent — re-running updates the block in place.

## Uninstall

```
./uninstall.sh
```

Removes the `# tgo start..end` block from `~/.zshrc`.

## Environment

| Variable | Default | Purpose |
|---|---|---|
| `HARNESS` | `opencode` | Editor/IDE launched in window 0 |
