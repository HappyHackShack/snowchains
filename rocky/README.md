# Image Builder notes

dnf install -y image-builder

alias ib='image-builder'
image-builder list

ib describe qcow2 --distro=rocky-10.2
ib build qcow2 --distro="rocky-10.2" --blueprint=my-r10.toml
