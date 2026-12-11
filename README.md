# <img src=".github/assets/gripper.png" alt="gripper" width="128">

Rent a GPU from your terminal. Set a time limit and connect over SSH.

**Providers** · Runpod · Vast.ai · Lambda Cloud

## Install with Homebrew

```sh
brew tap artinnok/gripper https://github.com/artinnok/gripper.git
brew install artinnok/gripper/gripper
gripper
```

On first launch, add your provider API key and choose an SSH key. Press `a` to rent a GPU and `s` to connect.

Keep gripper open for automatic deletion. If you quit, billing continues. Reopening gripper deletes overdue GPUs.
