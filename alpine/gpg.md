# GnuPG Notes

gpg --full-generate-key

gpg --detach-sign message.txt

gpg --verify message.txt.sig message.txt

gpg --list-keys

gpg --armor --export your.email@domain.com > my-pub-key.asc
gpg --armor --export Billy > billy.pub

# Import
echo "91E745C337DDF289CD4329241512403211AA8756:6:" > trust.txt

gpg --import billy.pub
gpg --import-ownertrust trust.txt
