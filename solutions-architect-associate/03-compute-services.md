# Compute

## Elastic Compute Cloud (EC2)

Amazon's Elastic Compute Cloud (EC2) provides secure, resizable compute capacity in the cloud. This service provides
the cloud equivalent of virtual machines that allows provisioning of resources in minutes. 

All instances are assigned at least one private IP address by default. Additional public or private addresses can 
be added. 

### Pricing Models

When using EC2 you only pay for the resources you use. Instances may be purchased using four pricing models.

 * **On-demand** - Billed by the hour (or second) that the instance is running and in-use. This pricing options is
                   flexible with no long-term commitment and is useful for unpredictable workloads, temporary needs, 
                   or development / experimentation.
 * **Reserved** - Requires a commitment to buy a specific amount of capacity and pay the entire cost up-front. This can
                  result in discounts of up to 75% when compared to on-demand instances. This is useful for applications
                  that have predictable usage and capacity requirements. 
 * **Spot** - Allows for purchasing of unused capacity for as much as a 90% discount when compared to on-demand instances.
              Prices for spot instances fluctuate depending on demand. Useful for applications with flexible start and
              end times, are cost sensitive, or for urgent needs for large amounts of additional compute capacity. 
              Uptime is not guaranteed for spot instances.
 * **Dedicated** - Reserves a physical EC2 instance dedicated for use. This option comes with a high cost, but may be 
                   needed for compliance or licensing reasons. The server can be purchased on-demand or reserved.

By default, all EC2 instance types (other than dedicated) are shared tenancy where the instance shares physical
resources with other AWS customers.

### Amazon Machine Images

EC2 instances are created based on Amazon Machine Images (AMI). An AMI provides a template for an EC2 instance including
OS, configuration, and initial data. Images may be obtained from a variety of sources including:

  * **Amazon Quick Start AMIs** - Amazon maintained AMIs for common OS choices (Linux, Windows, etc.). Up-to-date and 
                                  officially supported.
  * **AWS Marketplace AMI** - Third-party images that are official releases from vendors.
  * **Community AMI** - Maintained by independent vendors / organizations.
  * **Private AMI** - Images you create and maintain for your organization.

*Note: Some AMIs may have additional fees for licensing.*

### Storage

#### EC2 Instance Store

EC2 instance store provides ephemeral storage volumes that are physically attached to the host server on which the
instance is running. This volume provides very high IOPS and low latency (often faster than EBS). The data on this 
volume is lost when an instance restarts or is terminated. This storage type is ideal for temporary data like cache
or swap. *Note: Only certain instance types include instance store volumes.*

#### Elastic Block Storage (EBS)

Amazon Elastic Block Storage (EBS) provides persistent block-level storage volumes that can be attached to EC2 instances.
These are like virtual hard drives that are preserved even if an EC2 instance is terminated or restarted. 

 * **EBS Provisioned IOPS** - High-performance EBS volumes designed for critical applications with high IO requirements. 
 * **EBS General Purpose SSD** - Best balance of cost and performance for most workloads.
 * **HDD Volumes** - Optimized to be cost-efficient for large sequential IO workloads. 

EBS Volume Features:

 * Can be encrypted.
 * Can be backed up or copied using snapshots. 
 * Can be resized without downtime. 
 * Highly durable (99.999%) with automatic replication with an availability zone.

### EC2 Instance Security

#### Security Groups

 * Security groups operate as virtual firewalls controlling inbound and outbound traffic to EC2 instances.
 * By default, a security group blocks all incoming and outbound traffic. 
 * Rules are defined to check for source/destination address, port, and protocol.
 * Rules can be defined to reference other security groups instead of IP or CIDR block rules.

#### IAM Roles

 * Allow for controlling access to resources, like EC2 instances.
 * Can be used to give resources or users access to your instances.
 * Give your EC2 instance permission to use other resources (e.g., RDS DB).

#### NAT Devices

 * Provide access to the internet without the EC2 instance being accessible from the internet. 
 * **NAT Instance** - A NAT instance is a user-managed EC2 instance in a public subnet that performs Network Address 
                      Translation, allowing instances in private subnets to access the internet while remaining  
                      unreachable from outside.
 * **NAT Gateway** - A NAT Gateway is a fully managed AWS service that provides highly available, scalable NAT for 
                     private subnets, automatically handles failover and scaling without any server management.

## Auto Scaling

EC2 Auto Scaling automatically adds or removes EC2 instances based on demand, using metrics like CPU utilization, 
request count, or custom CloudWatch alarms to maintain performance and cost efficiency. It works with Application Load 
Balancers or target tracking policies to seamlessly scale applications across multiple Availability Zones while ensuring 
high availability and fault tolerance.

* **Launch Configuration** - Used to define the parameters needed for launching an EC2 instance.
* **Launch Template** - Similar to a Launch Configurations, but are more flexible and can be used to launch one-off instances.
* **Auto Scaling Group** - A set of EC2 instances managed by EC2 Auto Scaling. An auto scaling group can be configured
                           to direct traffic to instances in the group.
* Health checks can be configured to monitor the application instance to determine if it is still healthy.
* Scaling Policies can be used to control how auto scaling manages the number of instances. 
  * *Minimum* - Ensures the number of healthy instances never goes below a specific value.
  * *Maximum* - Ensures the number of healthy instances never goes above a specific value.
  * *Desired Capacity* - Optional setting that must be between the minimum and maximum values that is a desired 
                         capacity. Otherwise, the auto scaling group starts with the minimum size.

## Container Services

* **Elastic Container Service (ECS)** - Allows you to quickly launch clusters of hundreds or thousands of containers.
                                        Lets you define the number of container images, environment resources, and 
                                        application configuration and AWS manages creation of the underlying resources.
* **ECS Anywhere** - Tools for extending ECS to your on-premise hardware.
* **Elastic Kubernetes Service (EKS)** - Fully managed kubernetes (k8s) container orchestration service.
* **Elastic Container Registry (ECR)** - Managed docker container registry for storing container images.

## Lambda

## Elastic Load Balancing

## Elastic Container Service

## Elastic Beanstalk