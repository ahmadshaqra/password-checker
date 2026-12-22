#!/bin/bash

inputString="$1"

# hashes input using sha1
inputHash=$(printf '%s' "$inputString" | sha1sum | awk '{print toupper($1)}')

# partitions hash
hashPrefix="${inputHash:0:5}"
hashSuffix="${inputHash:5}"

# queries api
apiUrl="https://api.pwnedpasswords.com/range/$hashPrefix"
apiResponse=$(curl -s --fail "$apiUrl") || {
    echo "Error retrieving data from API"
    exit 1
}

# searches api response
foundMatch=$(echo "$apiResponse" | grep -i "^${hashSuffix}:")

# returns results
if [ -z "$foundMatch" ]; then
    echo "This password has not been seen in any data breaches!"
else
    countInt=$(echo "$foundMatch" | cut -d ':' -f 2)
    countString=$(awk -v n="$countInt" 'BEGIN { printf "%\047d", n }')
    echo "This password has been seen $countString times before in data breaches!"
fi
