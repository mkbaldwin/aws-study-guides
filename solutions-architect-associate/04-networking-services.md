# Networking

## Classless Inter-Domain Routing (CIDR)

Classless Inter-Domain Routing (CIDR) is a method for allocating IP addresses and routing IP packets on the internet. 
It replaces the older class-based system (Class A, B, C) with a more flexible approach using prefix lengths. It is 
primarily used for IPv4 IP addresses.

* IPv4 addresses are 32-bit numbers that are typically represented as four decimal octets separated by dots. 
  Each octet is a number from 0 to 254 representing one byte of the IP address.
* CIDR notation is of the format: IP/Prefix
  * The IP portion is the base address of the block. Usually this is an IP where the host bits will all be zero.
  * The prefix length is a value from 0 to 32 and specifies the number of network bits.
  * The remaining portion of the bits are used to represent individual hosts.
  * A subnet mask is derived from the prefix where the first n bits are set to 1.

### Calculating Number of Hosts

The following formula can be used to calculate the number of hosts for a CIDR block. Assuming that $n$ is the CIDR 
prefix length and $H_T$ is the resulting number of hosts.

$$
H_T=2^{(32-n)}
$$

This will give you the count of all IP addresses in the range, including the network and broadcast addresses. 
To calculate the total number of usable hosts ($H_U$) use the following formula.

$$
H_U=2^{(32-n)}
$$

Note that blocks `/31` and `/32` have special rules and cannot be calculated using the two formulas above.

| Prefix | Number of Hosts |
|-------:|-----------------|
| /31    | 2               |
| /32    | 1               |

### Calculating Start and End IPs

There are two approaches that can be used to calculate the start and end IP addresses for a CIDR block. Note that the `/0` prefix is special and covers all IP addresses.

#### Using Binary

1. Convert the IP address into binary format.
2. The first `n` bits represent the network prefix and should not be modified.
3. To calculate the start IP (network address) set all of the host bits to `0`.
4. To calculate the end IP (broadcast address) set all of the host bits to `1`.
5. Convert thje binary number back to decimal.

#### Without Binary

1. The start IP ($I_S$) will usually be the given IP address (assuming it is the network address).
2. The end IP ($I_E$) can be calculated with the following formula.

$$
I_E=I_S + 2^{(32-n)} - 1
$$

## Virtual Private Cloud (VPC)

A Virtual Private Cloud (VPC) is a virtual network that can contain EC2 instances as well as other AWS resources. 

 * Each VPC is logically isolated from all other networks.
 * A VPC exists only in one region. 
 * An AWS account can contain multiple VPCs.
 * Each VPC consists of at least one contiguous range of IP addresses defined as a CIDR block. A primary CIDR
   block must be defined at the time of VPC creation.
 * Additional secondary CIDR blocks can be added after VPC creation.
 * IPv6 CIDR blocks can be used, but they are assigned by AWS and you cannot select the range.
 * You can use any range (RFC 1918), but it is recommended to use one of:
   * 10.0.0.0./8
   * 172.16.0.0/12
   * 192.168.0.0/16

### Subnets

 * Subnets allow you to isolate network resources from each other.
 * You can use subnets to carve out smaller blocks from your VPC CIDR blocks.
 * The first four IP addresses in the subnet are reserved by AWS. If you did a 172.16.100.0/24 subnet the following are reserved:
   * 172.160.100.0
   * 172.160.100.1   - Gateway / Router
   * 172.160.100.2   - Amazon Provided DNS server
   * 172.160.100.3   - Reserved
   * 172.160.100.255 - Broadcast
 * Subnets in a single VPC cannot overlap
 * Commonly, the subnet's prefix length will be larger than the VPC CIDR to allow for IP addresses in other Availability Zones.
 * A subnet can only exist in one availability zone.

**AWS specific rules:** The CIDR block prefix length must be at least `/16` and AWS will reserve 5 IP addresses out of 
each network for special use, and they will not be usable to your application.

### Elastic Network Interface

An elastic network interface (ENI) is a virtual network card that enables EC2 instances to communicate with other 
resources.

Key Properties
 * **Primary ENI**: First ENI attached to an instance; cannot be detached
 * **Primary private IP**: Every instance requires one, bound to the primary ENI
 ***Secondary ENIs**: Can attach additional ENIs with their own IPs (same or different subnets)
 * Each ENI has its own: private IPv4/IPv6 addresses, MAC address, security groups

#### Enhanced Networking (Higher Performance)

Enhanced networking enables EC2 instances to achieve significantly higher network performance by bypassing the traditional 
virtualization overhead and allowing direct access to the underlying physical network hardware. It is implemented through 
either the Elastic Network Adapter (ENA) or the older Intel 82599 VF interface.

To use enhanced networking your OS must have compatible drivers. These drivers are included and enabled by default on
Amazon Linux, Ubuntu, and all HVM AMIs. 

| Type                          | Max Speed      | Instance Support                  |
|-------------------------------|----------------|-----------------------------------|
| Elastic Network Adapter (ENA) | Up to 100 Gbps | Most current-generation instances |
| Intel 82599 VF Interface      | Up to 10 Gbps  | Limited older instance types      |
Table: Enhanced Networking Interfaces

### Internet Gateway & Routing

Control of how traffic moves in and out of your VPC is done using routes stored in route tables. A route determines
where traffic can move and consists of a destination IP prefix and a target resource.

 * Destination must be in IPv4 or IPv6 CIDR notation.
 * The local route is the only mandatory route that exists in every route table. 
 * The router will route traffic based on the most specific route first (closest match).

An Internet Gateway (IGW) is a horizontally scaled, redundant AWS-managed component that allows resources in a VPC to 
connect to the public internet and receive inbound traffic.

To enable internet access you must configure a default route.

|    Property | Value     | Notes                  |
|------------:|-----------|:-----------------------|
| Destination | 0.0.0.0/0 | Route all IP Addresses |
|      Target | ig-xxxxx  | Your Internet Gateway  |
Table: Default route properties for internet access

### Security Groups

AWS Security Groups act as stateful virtual firewalls that control inbound and outbound traffic at the EC2 instance (or ENI) level.

 * **Default behavior**: Deny all traffic unless explicitly allowed; only *allow* rules exist (no deny rules).
 * **Stateful**: If you allow an inbound request, the response is automatically permitted outbound (regardless of outbound rules).
 * **Key features**: Can reference other security groups as sources, instantly apply changes to all attached resources, 
                     supports IPv4/IPv6, and allows up to 60 inbound + 60 outbound rules per group (higher with prefixes).
 * Rules are evaluated collectively across all groups attached to an instance, and one allow rule from any group permits the traffic.

### Network Access Control Lists (ACLs)

Network Access Control Lists (NACLs) are stateless firewalls that control traffic at the subnet level in a VPC. These
function much like firewall rules on a traditional router.

 * Consist of allow and deny rules that are processed in numerical order (lowest first).
 * Only one NACL is allowed per subnet. 
 * NACL is stateless and does not use connection tracking to automatically allow reply traffic.
 * Evaluated before security groups; apply to all instances in the subnet.

### AWS Network Firewall 

AWS Network Firewall is a managed, stateful firewall service for VPCs that provides advanced traffic inspection and 
filtering at scale.

 * Deployed as a network appliance in your VPC with dedicated subnets. 
 * Supports stateless and stateful packet filtering riles, web filtering, and intrusion detection & prevention.
 * Can provide centralized visibility on all traffic. 
 * Can work across multiple AWS accounts. 

## Direct Connect

## Route 53

## CloudFront

