
echo "⌛ Launch FTP..."

if id "$FTP_USR" >/dev/null 2>&1; then
    echo "User $FTP_USR already exists, skipping adduser."
else
    adduser --disabled-password --gecos "" "$FTP_USR"
fi

echo "$FTP_USR:$FTP_PWD" | chpasswd

rm -rf "/home/$FTP_USR"
ln -s /home/ftpuser/wordpress "/home/$FTP_USR"

chown -R "$FTP_USR":"$FTP_USR" /home/ftpuser/wordpress

mkdir -p /var/run/vsftpd/empty

echo "$FTP_USR" >> /etc/vsftpd.userlist

echo "✅ FTP started on :21"
exec /usr/sbin/vsftpd /etc/vsftpd/vsftpd.conf