#!/bin/sh

echo "⌛ Launch FTP..."

if id "$FTP_USR" >/dev/null 2>&1; then
    echo "User $FTP_USR already exists, skipping adduser."
else
    adduser --disabled-password --gecos "" "$FTP_USR"
fi

# Configurer le mot de passe
echo "$FTP_USR:$FTP_PWD" | chpasswd

# Supprimer home par défaut et mettre un lien vers wordpress
rm -rf "/home/$FTP_USR"
ln -s /home/ftpuser/wordpress "/home/$FTP_USR"

# Changer la propriété du volume monté
chown -R "$FTP_USR":"$FTP_USR" /home/ftpuser/wordpress

# Dossier nécessaire pour vsftpd secure_chroot_dir
mkdir -p /var/run/vsftpd/empty

# Ajouter utilisateur à la liste autorisée si pas déjà dedans
echo "$FTP_USR" >> /etc/vsftpd.userlist

echo "✅ FTP started on :21"
exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf