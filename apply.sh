#/usr/bin/env sh

if [ -z $1 ]; then
    echo "Usage: $0 <HOME_DIR>"
    exit 1
fi

# vim folder
cp -rv vim "$1/.vim"

# append these to bashrc
cat << EOF >> "$1/.bashrc"
export PATH="\$PATH:$1/opt/bin"
export CMAKE_GENERATOR="Ninja"
EOF


