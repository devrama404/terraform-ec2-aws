Konfigurasi Terraform di atas digunakan untuk membuat sebuah EC2 instance di AWS.

1. Provider AWS
provider "aws" {
  region = "ap-southeast-3"
}

Bagian ini memberi tahu Terraform bahwa resource akan dibuat di AWS dan menggunakan region Asia Pacific (Jakarta).


2. Security Group untuk SSH

resource "aws_security_group" "allow_ssh" {

Terraform membuat Security Group bernama allow_ssh.

Inbound Rule
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}

Rule ini mengizinkan koneksi:

Protocol: TCP
Port: 22 (SSH)
Source: 0.0.0.0/0 (semua alamat IP di internet)

Memberi nama Security Group di AWS Console menjadi allow_ssh.

3. EC2 Instance
resource "aws_instance" "my_server" {

Terraform membuat sebuah mesin virtual EC2.

AMI
ami = "ami-07e452a5bd506739f"

AMI (Amazon Machine Image) adalah template sistem operasi yang akan digunakan.

Menentukan spesifikasi server.

t3.micro memiliki:

2 vCPU
1 GiB RAM
Eligible Free Tier pada beberapa akun

Hasil:

Cocok untuk belajar, testing, dan server ringan.
Key Pair
key_name = "terraformec2"

Menggunakan Key Pair AWS bernama terraformec2.

Hasil:

Anda dapat login ke instance menggunakan private key pasangan dari key pair tersebut.

Contoh:

ssh -i terraformec2.pem ec2-user@PUBLIC_IP

atau

ssh -i terraformec2.pem ubuntu@PUBLIC_IP

tergantung OS dari AMI yang digunakan.

Menghubungkan Security Group
vpc_security_group_ids = [
  aws_security_group.allow_ssh.id
]

Instance menggunakan Security Group yang dibuat sebelumnya.

Hasil:

Port SSH (22) terbuka sesuai rule Security Group.
Tag EC2
tags = {
  Name = "Terraform-Server"
}

Memberikan nama instance di AWS Console.

Hasil:

Instance tampil dengan nama Terraform-Server.


4. Output Public IP
output "public_ip" {
  value = aws_instance.my_server.public_ip
}

Setelah terraform apply, Terraform akan menampilkan alamat IP publik instance.

Contoh:

Apply complete!

Outputs:

public_ip = "43.218.xxx.xxx"
