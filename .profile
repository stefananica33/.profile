# Stefan Anica profile
export qwev_version=1

qwef_profile_install (){
if ! grep -q '. ~/.profile' ~/.bashrc ; then echo '. ~/.profile' >> ~/.bashrc ; fi
}

qwef_export_ps1 (){
if [ "$PS1" ]; then
  PS1="[\u@\h:\W]\\$ "
fi
}

qwef_ssh_add_and_connect() {
ssh-copy-id $@
ssh $@
}

# BEGIN
if [[ "$1" == "install" ]] ; then qwef_profile_install ; fi
alias sshc="qwef_ssh_add_and_connect"
qwef_export_ps1
