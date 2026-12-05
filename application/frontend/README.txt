JOEL CLOUD ARCHITECTURE - FINAL ALIGNMENT UPDATE

Copy the complete contents of this folder into /var/www/html/:
index.html, styles.css, script.js, assets/ and diagrams/.

The assets folder includes the full Joel Cloud logo displayed inside a square logo tile.
The diagrams folder includes both SVG source diagrams and PNG renderings. The page uses PNG
renderings so diagrams display consistently in browsers and at different laptop widths.

Back up the current website before replacing:
sudo mkdir -p /home/ec2-user/website-backup
sudo cp -a /var/www/html/. /home/ec2-user/website-backup/

After copying:
sudo chown -R apache:apache /var/www/html
sudo find /var/www/html -type d -exec chmod 755 {} \;
sudo find /var/www/html -type f -exec chmod 644 {} \;
sudo httpd -t
sudo systemctl reload httpd

Then refresh browser with Ctrl + F5.

Do not modify app.py, RDS, ALBs, target groups, Route 53, ACM or reverse-proxy.conf.

Deployment accuracy:
Six subnets across two Availability Zones; currently one Web EC2, one App EC2 and one
RDS MySQL instance. No Auto Scaling, standby DB, read replica or automatic failover is claimed.
