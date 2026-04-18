#!/bin/sh
read -p "find? " searchFor
rg -i $searchFor
