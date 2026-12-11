<p align="center">
  <img src=".github/assets/gripper.png" alt="gripper" width="224">
</p>

<p align="center"><strong>Rent cloud GPUs from your terminal.</strong></p>

## Install with Homebrew

```sh
brew tap artinnok/gripper https://github.com/artinnok/gripper.git

brew install artinnok/gripper/gripper
```

## Connect a provider

Create an API key with the [required permissions](#api-key-permissions) for your provider.

| Provider | API key settings |
| --- | --- |
| Runpod | [Credentials](https://console.runpod.io/user/credentials) |
| Vast.ai | [Manage keys](https://cloud.vast.ai/manage-keys/) |
| Lambda Cloud | [API keys](https://cloud.lambda.com/user/api-keys) |

Start Gripper to open setup.

```sh
gripper
```

Choose your provider, paste its API key, and select or generate an SSH key. Setup opens your GPU list.

## Rent a GPU

1. Press `a` and choose a GPU and region.
2. Enter a time limit or budget and press Enter to request the GPU.
3. When the GPU is ready, press `s` to connect over SSH.

Gripper deletes expired GPUs while open and on startup.

## API key permissions

| Provider | Required permissions |
| --- | --- |
| Runpod | **Restricted key**<ul><li>`catalog:read`</li><li>`pods:read`</li><li>`pods:write`</li><li>`authentication:read`</li><li>`authentication:write`</li></ul> |
| Vast.ai | <ul><li>`misc`</li><li>`instance_read`</li><li>`instance_write`</li><li>`user_read`</li><li>`user_write`</li></ul> |
| Lambda Cloud | **Workspace Member** role for the key owner<ul><li>Instance Type · Read</li><li>Instance · Launch</li><li>Instance · Read</li><li>Instance · Terminate</li><li>SSH Key · Create</li><li>SSH Key · Read</li><li>SSH Key · Delete</li></ul> |
