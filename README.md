*This project has been created as part of the 42 curriculum by rapohlen.*

[Subject](https://cdn.intra.42.fr/pdf/pdf/199946/en.subject.pdf)

### Description

*Discover the basics of networking.*

NetPractice is a networking mini-game where the player has to link networks together so that they can communicate. This is done by manipulating each node's IP/Subnet Mask and each router's routing table. There are 10 levels to complete, each one gradually increasing in complexity.

### Instructions

1. Run `make`

2. In a browser, open `http://localhost:49152` if it didn't automatically open

While playing the game, you can export your current level configuration by clicking the "Get my config" button. Your browser will download a .json (configuration) file for the current level.

Submission requirements: Submit 10 .json (configuration) files at the root of the repository, one for each level.

### Resources

https://subnetipv4.com/

And more (google "What is a subnet" "What is IPv4" "What is a router" etc...)

No LLM use, google works great and is more economic.

### Concepts

#### IPv4

IPv4 (Internet Protocol version 4) is the foundational addressing system used to identify devices on a network. An IPv4 address is a 32-bit number, usually written in dotted decimal form (e.g., 192.168.1.1). Every device connected to a network must have an IP address so that data can be sent to and from it.

IPv4 addresses are split into two parts: the network portion and the host portion. The network portion identifies which network a device belongs to, while the host portion identifies the specific device within that network. Because IPv4 uses only 32 bits, the total number of unique addresses is limited (~4.3 billion), which led to the need for techniques like NAT and eventually the development of IPv6.

#### Routers and NAT

A router is a device that connects multiple networks together and forwards packets between them. Unlike devices within the same network, which can communicate directly, communication between different networks must go through a router. Each router interface belongs to a different network, allowing it to act as a bridge between them.

Most home networks use Network Address Translation. NAT allows multiple devices on a private network to share a single public IP address. When a device sends a request to the Internet, the router replaces the private source IP with its own public IP and keeps track of the connection. When the response comes back, the router forwards it to the correct internal device. This both conserves IPv4 addresses and adds a layer of isolation between internal and external networks.

#### Subnets and Subnet Masks

A subnet (subnetwork) is a logical division of a larger network into smaller, manageable parts. Devices in the same subnet can communicate directly without needing a router. Subnets help organize networks, improve performance, and enhance security by isolating groups of devices.

A subnet mask defines how an IP address is divided into network and host portions. For example:

```
IP address:   192.168.1.10
Subnet mask:  255.255.255.0
```

Here, the subnet mask indicates that the first 24 bits belong to the network (192.168.1.0), and the remaining bits identify hosts. All devices in this subnet share the same network portion. Subnetting allows large networks to be split into smaller segments, reducing broadcast traffic and making routing more efficient.

#### CIDR (Classless Inter-Domain Routing)

CIDR is a modern method for representing IP address ranges and subnet masks. Instead of writing subnet masks in dotted decimal form, CIDR uses a suffix like /24, which indicates how many bits belong to the network portion.

For example:

`192.168.1.0/24`

means the first 24 bits define the network. CIDR allows for flexible allocation of IP ranges, unlike older class-based systems (Class A, B, C), which were inefficient and wasteful. It also enables route aggregation, where multiple networks can be grouped into a single routing entry, reducing the size of routing tables and improving efficiency across the Internet.

#### Switches

A switch is a device used to connect multiple devices within the same network (or subnet). Unlike a router, a switch operates at a lower level (Layer 2 of the OSI model) and uses MAC addresses to forward data only to the intended recipient, rather than broadcasting it to all devices.

When a device sends data, the switch learns which MAC address is associated with each port and builds a table. This allows it to efficiently direct traffic, reducing unnecessary network congestion. Switches are essential for building local networks (LANs), enabling many devices to communicate efficiently within the same subnet without involving a router.

#### For NetPractice

Here is a cheat sheet useful for solving subnetting problems:

```
0	128	192	224	240	248	252	254	255		Decimal
/0	/1	/2	/3	/4	/5	/6	/7	/8		CIDR (byte 1)
/8	/9	/10	/11	/12	/13	/14	/15	/16		CIDR (byte 2)
/16	/17	/18	/19	/20	/21	/22	/23	/24		CIDR (byte 3)
/24	/25	/26	/27	/28	/29	/30	/31	/32		CIDR (byte 4)
256	128	64	32	16	8	4	2	1		Range
```

Here is the list of IP addresses reserved for private networks:

```
10.0.0.0 – 10.255.255.255 (10/8 prefix)
172.16.0.0 – 172.31.255.255 (172.16/12 prefix)
192.168.0.0 – 192.168.255.255 (192.168/16 prefix)
```

Some other IP addresses are reserved (such as 127.0.0.1 or 0.0.0.0 reserved for localhost)
