#!/usr/bin/env bash

ip link set eth0 down
ip link set eth0 name access
ip link set access up

ip link set eth1 down
ip link set eth1 name core
ip link set core up

ip link set eth2 down
ip link set eth2 name sgi
ip link set sgi up

ip route add @NETWORK_UE_IP@ via @UE_DL_Gw@ dev sgi 

ip route add @SUBNET_ACCESS@ dev access
ip route add @SUBNET_CORE@ dev core
ip route add @SUBNET_SGI@ dev sgi

