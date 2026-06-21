# Zomato Clone - Terraform Deployment on AWS

## Pre-requisites
- AWS account with Access Key & Secret Key configured
- Terraform installed
- Git installed
- Zomato-Clone pushed to YOUR GitHub account

---

## Step 1 - Push Zomato-Clone to YOUR GitHub

1. Create a new repo on github.com named `Zomato-Clone`
2. From your local machine (PowerShell):

```powershell
cd "D:\Devops Training\Zommato\Zomato-Clone"
git init
git add .
git commit -m "first commit"
git remote add origin https://github.com/YOUR_USERNAME/Zomato-Clone.git
git push -u origin master
```

3. Update `userdata.sh` line:
   Replace `YOUR_GITHUB_USERNAME` with your actual GitHub username

---

## Step 2 - Configure AWS Credentials

```powershell
aws configure
# Enter: Access Key, Secret Key, region=ap-south-1, format=json
```

---

## Step 3 - Create EC2 Key Pair (if not already done)

Go to AWS Console → EC2 → Key Pairs → Create Key Pair
- Name: `zomato-key`
- Format: .pem
- Download and save it safely

---

## Step 4 - Run Terraform

```powershell
cd zomato-infra

terraform init
terraform plan -var="key_name=zomato-key"
terraform apply -var="key_name=zomato-key"
```

Type `yes` when prompted.

---

## Step 5 - Wait & Access

- After `apply`, note the `app_url` from outputs
- **Wait 3-4 minutes** for EC2 to boot and userdata.sh to complete
- Open browser: `http://<EC2-PUBLIC-IP>:3000`

---

## Check Logs (if app not loading)

SSH into EC2:
```bash
ssh -i zomato-key.pem ubuntu@<EC2-PUBLIC-IP>
cat /var/log/userdata.log
```

---

## Destroy (to avoid AWS charges)

```powershell
terraform destroy -var="key_name=zomato-key"
```
