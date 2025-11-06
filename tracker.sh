#!/bin/bash

# $1 is the argument or input(IP) that user will give. If user will give nothing then it will hit an erorr.
if [ -z "$1" ] 
then
    echo "Usage: $0 IP"
    exit 1
fi

#after the ip given it will search that ip from this site and store it's response. 
resp=$(curl http://ip-api.com/json/$1 -s) # -s is for silent mode of curl

status=$(echo $resp | jq '.status' -r) # -r is for plain or no color output of json.

if [ "$status" == "success" ]
then 
    country=$(echo $resp | jq '.country' -r)
    echo "COUNTRY: $country"

    country_code=$(echo $resp | jq '.countryCode' -r)
    echo "COUNTRYCODE: $country_code"

    regionName=$(echo $resp | jq '.regionName' -r)
    echo "REGION: $regionName"

    city=$(echo $resp | jq '.city' -r)
    echo "CITY: $city"

    zip=$(echo $resp | jq '.zip' -r)
    echo "ZIPCODE: $zip"

else 
    echo "Write a valid IP!"

fi

    