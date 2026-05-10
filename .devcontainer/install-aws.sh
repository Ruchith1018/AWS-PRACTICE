#!/bin/bash

cd /workspaces

curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

unzip awscliv2.zip

./aws/install -i /workspaces/aws-cli -b /workspaces/aws-bin

export PATH=/workspaces/aws-bin:$PATH
export AWS_CLI_AUTO_PROMPT=on-partial

echo 'export PATH=/workspaces/aws-bin:$PATH' >> ~/.bashrc

/workspaces/aws-bin/aws --version