#!/bin/bash

apt update -y
apt install -y nginx awscli

TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
-H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" \
-s http://169.254.169.254/latest/meta-data/instance-id)

AZ=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" \
-s http://169.254.169.254/latest/meta-data/placement/availability-zone)

HOSTNAME=$(hostname)

PRIVATE_IP=$(hostname -I | awk '{print $1}')

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
<title>AWS High Availability Demo</title>

<style>
body {
    font-family: Arial;
    background-color: #0f172a;
    color: white;
    text-align: center;
    padding-top: 80px;
}

.card {
    background: #1e293b;
    width: 60%;
    margin: auto;
    padding: 30px;
    border-radius: 10px;
}

h1 {
    color: #38bdf8;
}

.info {
    font-size: 20px;
    margin: 15px;
}
</style>
</head>

<body>

<div class="card">

<h1>High Availability Web Application</h1>

<div class="info">
<b>Instance ID:</b> $INSTANCE_ID
</div>

<div class="info">
<b>Availability Zone:</b> $AZ
</div>

<div class="info">
<b>Hostname:</b> $HOSTNAME
</div>

<div class="info">
<b>Private IP:</b> $PRIVATE_IP
</div>

<p>
Application deployed using Auto Scaling Group and Application Load Balancer.
</p>

</div>

</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx
