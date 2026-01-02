
Context: I was having issue copying ssh keys which is being used by reote-host remote_user
```
docker cp </path/file> <container>:<path>
```
Once copied change permission of the private key else you will get below erro
```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@         WARNING: UNPROTECTED PRIVATE KEY FILE!          @
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
Permissions 0440 for 'remote-key' are too open.
It is required that your private key files are NOT accessible by others.
This private key will be ignored.
Load key "remote-key": bad permissions
remote_user@remote-host's password: 
```

```
jenkins@8fd0f1db1b20:/opt/jenkins_home$ chmod 600 remote-key
jenkins@8fd0f1db1b20:/opt/jenkins_home$ ssh -i remote-key remote_user@remote-host
```

##Inventory###

```
vim hosts

paste
``
[all:vars]
ansible_connection = ssh

[UAT]
test ansible_host=remote-host ansible_user=remote_user ansible_private_key_file=/opt/jenkins_home/remote-key
``

```