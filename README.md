# Terraform for AWS

## 1. Create Git Repo
```
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com
git push -u origin main
```

## 2. Git Commands
```
git checkout -b feat/...
git status
git add .
git commit -m ""
git push origin feat/...
git checkout main
git pull
```

## 3.Terraform init
```
# Migrate State
terraform init -migrate-state
# Update versions
terraform init -upgrade
# For changing locks from DynamoDB to S3
terraform init -reconfigure
# Partial Backend
terraform init -backend-config=dev.s3.tfbackend
# Partial Backend + New Backend
terraform init -backend-config=prod.s3.tfbackend -migrate-state
```

## 4. Tererafrom Commands
```
terraform apply -auto-approve
terraform destroy -auto-approve
# Effective version of terraform and providers
terraform version
```