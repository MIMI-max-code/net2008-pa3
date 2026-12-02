#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

#This condition runs when ./run.sh destroy is used. It will initialize Terraform then destroy everything built on infra and approves it
if [ "${1:-}" = "destroy" ]; then
  terraform -chdir=infra init -input=false
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi

mkdir -p evidence

#Docker builds image from app
docker build -t net2008-pa3:1.0 app

#Terraform initialized and inputs the summary into evidence file
terraform -chdir=infra init -input=false
terraform -chdir=infra apply -auto-approve | tee evidence/terraform_apply.txt

# Reads the outputs.tf from terraform and gives STUDENT_ID my last 4 digits and the report_url value
STUDENT_ID=$(terraform -chdir=infra output -raw student_id_last4)
REPORT_URL=$(terraform -chdir=infra output -raw report_url)

# 3. Runs Ansible twice and save the second run. We need the -e "student_id_last4=$STUDENT_ID" part since without it, it would give my webpage a student id of 0000 as configured in group_vars
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=$STUDENT_ID"
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=$STUDENT_ID" | tee evidence/ansible_run2.txt

# 4. Check endpoints with check_report with what is contained in the REPORT_URL variable(which is the url from outputs.tf) and save published summary.json
python3 tools/check_report.py "$REPORT_URL" | tee evidence/check_report.txt
curl -fsS "$REPORT_URL/summary.json" -o evidence/summary.json
