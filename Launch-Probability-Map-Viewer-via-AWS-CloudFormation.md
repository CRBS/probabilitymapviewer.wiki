[aws]: https://aws.amazon.com/
[ec2]: https://aws.amazon.com/ec2/
[m5]: https://aws.amazon.com/ec2/instance-types/m5/
[c5]: https://aws.amazon.com/ec2/instance-types/c5/
[global_infrastructure]: https://aws.amazon.com/about-aws/global-infrastructure/
[cloudformation]: https://aws.amazon.com/cloudformation/
[ssh]: https://en.wikipedia.org/wiki/Secure_Shell
[pricing]: https://aws.amazon.com/ec2/pricing/on-demand/
[ec2keypair]: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html
[ipv4cidr]: https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing
[ipv4]: https://en.wikipedia.org/wiki/IPv4
[stack]: https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html

This page describes steps to run Probability Map Viewer via an [AWS][aws] [EC2][ec2] instance via [CloudFormation][cloudformation].

[Disclaimer](Disclaimer)

**WARNING: Running the CloudFormation stack described below will result in EC2 charges ($0.9-$3 per hour runtime)**

## Prerequisites

* [AWS][aws] account
* Ability to launch [m5][m5] or [c5][c5] instances. To check [click here.](Check-and-increase-AWS-EC2-limits)
* A [ssh][ssh] client
* Import or create [AWS key pair][ec2keypair] used to connect to instance via [ssh][ssh]. 

## Step 1 Launch Probability Map Viewer CloudFormation Create Stack

**Click** the **Launch Stack** icon below to launch the Probability Map Viewer CloudFormation template which will spin up 1 EC2 instance (~10 minutes to bootup):

**Link below will launch in Oregon Region:**

[![Launch Probability Map Viewer AWS CloudFormation link](https://s3.amazonaws.com/cloudformation-examples/cloudformation-launch-stack.png)](https://console.aws.amazon.com/cloudformation/home?region=us-west-2#/stacks/new?stackName=probabilitymapviewer-stack-3-0-1rc3&templateURL=https://s3-us-west-2.amazonaws.com/probabilitymapviewer-releases/3.0.1rc3/probabilitymapviewer_3.0.1rc3_basic_cloudformation.json)

**WARNING: Running the above CloudFormation stack will result in EC2 charges**

## Step 2 Create Stack - Select Template

Clicking the **Launch Stack** icon above will open a new window in the browser as seen below. 

Click the **Next** button circled in red below.

![Initial create stack page](images/initial_create_stack_page.png)

## Step 3 Create Stack - Specify Details
After clicking **Next** a page similiar to the one below will be displayed. 

This page lets one configure details about the [CloudFormation][cloudformation] stack. Information about the fields are below this figure. 

When satisfied with configuration click **Next** circled in red.

![Configure stack](images/configure_stack.png)

![Stack name field](images/configure_stack_stack_name.png)

 * This field sets the name of the stack. By default Probability Map Viewer [CloudFormation][cloudformation] template uses the name **probabilitymapviewer-stack-VERSION**, but can be customized if desired. 

**NOTE:** Duplicate stack names are **NOT** allowed so multiple launches will require adjustment of this field.


![Disksize field](images/configure_stack_disksize.png)

 * This field sets the size of the disk on the [EC2][ec2] instance to spin up. The default is **100** gigabytes and max value is **2000** since that is the largest a boot disk partition can be made. 

![EC2 instance type field](images/configure_stack_instancetype.png)

 * Defines, via dropdown, type of [EC2][ec2] instance to spin up. See [Pricing][pricing] for current prices.

![Keypair field](images/configure_stack_keyname.png)

 * Sets [ssh][ssh] [Keypair][ec2keypair] to add to the [EC2][ec2] instance that will be spun up. This field is a dropdown listing [Keypairs][ec2keypair] already setup with [AWS][aws] account. This must be set otherwise it will **NOT** be possible to [ssh][ssh] into the machine. [Click here for more information on AWS EC2 Keypairs][ec2keypair]

![AccessLocation field](images/configure_stack_accesslocation.png)

 * Sets what [IPV4][ipv4] ip addresses are allowed to access [EC2][ec2] instance. This field expecs an [IPV4 Cidr][ipv4cidr]. The default value of **0.0.0.0/0** allows access from everywhere and is **NOT** recommended. It is probably better to set the ip address to the address of your machine. Sites like (https://www.whatismyip.com/) can get retrieve your ip address and the cidr notation for single address is just the address with **/32** added to the end. 


When satisfied with configuration click **Next**

## Step 4 Create Stack - Options
This next page offers more configuration options, but these can be skipped. Just scroll down and click **Next** which circled in red in the figure below to review the stack configuration:

![More configuration options](images/options_top.png)

## Step 5 Create Stack - Review

This next page (as shown below in figure) lets one review the configuration of the stack to be created. If satisfied click **Create** (circled in red below):

![Create stack review page](images/create_stack.png)

## Step 6 CloudFormation Console

After creating the [stack][stack] from the previous step. The next page displayed will look like the figure below. Click the refresh icon circled in red.

![CloudFormation Console](images/first_page_after_stack_created.png)

After clicking on the refresh icon the view should change to a table and a row should show the created [CloudFormation][stack] like the following figure:

![CloudFormation console with stack](images/stack_after_refresh.png)

## Step 7 CloudFormation Table view - Waiting for Completion of Stack Creation

To get detailed views of information about the stack being created click in two locations circled in red. Once in the row with the stack (NOT on stack name since that will take you to a detailed view) and once on the icon to bring up the lower detail panel.

![detailed view](images/detailed_tableview.png)

## Step 8 CloudFormation Table view - Outputs view

When status for [CloudFormation stack][stack] is green and says **CREATE_COMPLETED** (Could take 10 minutes) click on tab circled in red and select **Outputs**

![switching tabs](images/switching_tabs.png)

## Step 9 Get Public IP Address

Note the ip address circled in red. This will appear and be available once the [CloudFormation stack][stack] has completed.  

![public ip address](images/get_public_address.png)

## Step 10 Connecting to server and running Probability Map Viewer

[Demorun 1 Probability Map Viewer in single image analysis mode](Probability-Map-Viewer-in-single-image-analysis-mode)

[Demorun 2 Probability Map Viewer in collection mode](Probability-Map-Viewer-in-collection-mode)

## Shutting down CloudFormation stack

**WARNING:** Until this operation described below is done AWS charges will continue to acrue

[Click here for instructions on how to shutdown/delete CloudFormation stack created above](Shutting-down-Probability-Map-Viewer-AWS-CloudFormation)

