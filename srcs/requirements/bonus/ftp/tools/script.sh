#!/bin/sh

# Remplace le fichier de config s'il existe en tmp
if [ -f "/tmp/vsftpd.conf" ]; then
    cp /etc/vsftpd/vsftpd.conf /etc/vsftpd/vsftpd.conf.bak
    mv /tmp/vsftpd.conf /etc/vsftpd/vsftpd.conf
fi

# Ajout utilisateur non interactif avec home défini
adduser --disabled-password --gecos "" --home /home/ftpuser/wordpress $FTP_USR

# Configure le mot de passe
echo "$FTP_USR:$FTP_PWD" | chpasswd &> /dev/null

# Crée le dossier FTP s'il n'existe pas et donne les droits
mkdir -p /home/ftpuser/wordpress
chown -R $FTP_USR:$FTP_USR /home/ftpuser/wordpress

# Crée le dossier obligatoire pour vsftpd secure_chroot_dir
mkdir -p /var/run/vsftpd/empty

# Ajoute l'utilisateur à la liste autorisée
echo $FTP_USR | tee -a /etc/vsftpd.userlist &> /dev/null

echo "FTP started on :21"
exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf