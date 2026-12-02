# Containerized Infrastructure Pipeline

This pipeline uses Python, Docker, Terraform, and Ansible to turn log files into a summary and publish it to a small page.

To run this, you must have WSL2 (Ubuntu), Python, Docker, Terraform, and Ansible installed on your device. You may also need `community.docker` if it is not installed.

How to run:

1. Run the command `./run.sh`
2. To restart from a clean state, run the command `./run.sh destroy`
3. Check the page: `http://localhost:8800`
