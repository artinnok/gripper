# Gripper

Manage cloud GPUs on Runpod, Vast.ai, and Lambda Cloud from your terminal.

## Install with Homebrew

From a Git checkout containing the Gripper formula, run:

```sh
brew tap artinnok/gripper "$(git rev-parse --show-toplevel)"
brew install artinnok/gripper/gripper
gripper
```

The first launch opens interactive setup for provider credentials and SSH access. Run `gripper --help` for CLI commands.

## GPU deadlines

Keep the terminal interface open for automatic deletion at the TTL deadline. Closing it leaves GPUs running and billing. Reopening Gripper processes overdue GPUs. To remove a GPU immediately, run `gripper rm <name>`.

## Upgrade or uninstall

```sh
brew update
brew upgrade artinnok/gripper/gripper
```

Homebrew keeps the application separate from the configuration and GPU deadlines in `~/.gripper`. Existing installations using `~/.galloc` keep using that directory.

`brew uninstall gripper` removes the application. Your configuration, SSH keys, and GPU deadlines stay on disk. Any GPUs still running at the provider continue to incur charges.
