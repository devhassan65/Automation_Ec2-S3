#!/bin/bash

AMI_ID="ami-0c02fb55956c7d316" # Amazon Linux 2 (for us-east-1)
INSTANCE_TYPE="t2.micro"
KEY_NAME="dev_hassan"  # Replace with your key
SECURITY_GROUP="sg-04d5fbe620f206335"
INSTANCE_NAME="EC2WithS3Access2"


# Launch EC2 instance
INSTANCE_ID=$(aws ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-group-ids $SECURITY_GROUP \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
  --query "Instances[0].InstanceId" \
  --output text) \
   >/dev/null 2>&1

echo "✅ EC2 Instance Launched: $INSTANCE_NAME with id $INSTANCE_ID"
