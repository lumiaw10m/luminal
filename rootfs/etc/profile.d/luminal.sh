PS1='\[\033]0;\w\007\]\h:\w\$ '

[ "$PWD" = / ] && cd

if [ ! -e /var/lib/luminal-welcomed ]; then
    : > /var/lib/luminal-welcomed
    if [ -n "$LUMINAL_PRIVATE_HOME" ]; then
        echo "Welcome to Luminal. Windows wouldn't let Luminal use Documents\\Luminal, so your home folder is inside the app."
    else
        echo 'Welcome to Luminal. Your home folder is Documents\Luminal.'
    fi
    echo 'Install anything you like with apk.'
fi
