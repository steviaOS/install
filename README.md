# steviaOS

1. [./Settings Checklist.md](./settings checklist.md)
### Install "steviaOS"
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/steviaOS/install/HEAD/install.sh)"
```



&nbsp;

Now finish setting up macOS.
### ssh
1. `vi /etc/ssh/sshd_config`
   2. PasswordAuthentication no, PubkeyAuthentication yes