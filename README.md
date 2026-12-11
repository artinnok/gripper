<p align="center">
  <img src=".github/assets/gripper.png" alt="gripper" width="104" height="104">
</p>

Rent a GPU from your terminal, set a time limit, and connect over SSH. Gripper deletes the GPU when its time runs out, or on the next launch if the app is closed.

## Install with Homebrew

```sh
brew tap artinnok/gripper https://github.com/artinnok/gripper.git
brew install artinnok/gripper/gripper
gripper
```

On first launch, enter your provider’s API key and choose an SSH key. Press `a` to rent a GPU and `s` to connect.

## Supported providers

| Provider | API key settings |
| --- | --- |
| Runpod | [Credentials](https://console.runpod.io/user/credentials) |
| Vast.ai | [Manage keys](https://cloud.vast.ai/manage-keys/) |
| Lambda Cloud | [API keys](https://cloud.lambda.com/user/api-keys) |
