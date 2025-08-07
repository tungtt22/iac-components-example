# Introduction 
This reposiory will defined all modules using for create the infrastructure 

# Validation Terraform Code in Local
## TFLINT
- Install `tflint` by following link the link https://github.com/terraform-linters/tflint?tab=readme-ov-file#installation
- Run `tflint` by command
```
tflint --recursive --config "$(pwd)/.tflint.hcl" --format compact
```

## Checkov
- Install `checkov` by following guideline in the link https://www.checkov.io/2.Basics/Installing%20Checkov.html
- Run `checkov` by command
```
checkov --directory ./ --config ./.checkov.yml
```
