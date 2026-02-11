 	
#!/bin/bash
#
##########################
# Author: Karthick
# Date:3/2/2026
#
# Version: v1
# This script will report the AWS Resource usage

###############################################

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users

# list s3 buckets
echo "Print list of S3 buckets"
aws s3 ls > resourceTracker

#list EC2 Instances
echo "Print list of EC3 Instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'
aws ec2 describe-instances

# list the AWS Lambda functions
echo "AWS Lambda functions"
aws lambda list-functions >> resourceTracker:q!

# list IAM Users
echo "IAM"
aws iam list-users

