[aws]: https://aws.amazon.com/
[ec2]: https://aws.amazon.com/ec2/
[global_infrastructure]: https://aws.amazon.com/about-aws/global-infrastructure/
[cloudformation]: https://aws.amazon.com/cloudformation/
[awsconsole]: https://aws.amazon.com/console/
[ssh]: https://en.wikipedia.org/wiki/Secure_Shell
[pricing]: https://aws.amazon.com/ec2/pricing/on-demand/
[ec2keypair]: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html
[ipv4cidr]: https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing
[ipv4]: https://en.wikipedia.org/wiki/IPv4
[stack]: https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html

This page describes steps to delete/shutdown the Probability Map Viewer [CloudFormation][cloudformation] stack.

[Disclaimer](Disclaimer)


**WARNING: Until CloudFormation stack is deleted it will still incur EC2 charges**

## Step 1 Navigate to CloudFormation Console

Log in to the [AWS Management Console][awsconsole] and select [CloudFormation][cloudformation] in the Services menu.

## Step 2 Invoke Delete Stack

Check box (circled in red) next to [stack][stack] to delete and click on **"Actions"** button (circled in red) and select **"Delete Stack"** as seen in image below. Also be sure to click **"Yes"** on subsequent confirm dialog.

![Delete Stack from CloudFormation console](images/delete_stack.png)

## Step 3 Stack Deletion in Progress

After confirming deletion of [stack][stack] the status should now show something similar to **"DELETE_IN_PROGRESS"** in status field of [stack][stack] (circled in red below) if [stack][stack] is being deleted.

![Delete Stack in progress in CloudFormation console](images/delete_in_progress.png)