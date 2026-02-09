# SSHUtils.jl

Some collections on ssh related function.

## ssh-copy-id

Useful on Windows where the command isn't available.

```jl
using SSHUtils
ssh_copy_id("remotehost") # default copy id_rsa.pub
ssh_copy_id("remotehost",key_path="~/.ssh/id_ed25519.pub") # specify another path
```