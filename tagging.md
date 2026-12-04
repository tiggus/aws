  aws resourcegroupstaggingapi get-resources | jq '.ResourceTagMappingList[].ResourceARN' | \
 awk -F '[:/]' '
            {
                if ($3 == "s3") {
                    print "Service: " $3 ", Resource: bucket"
                } else if ($3 == "sns") {
                    print "Service: " $3 ", Resource: topic"
                } else {
                    print "Service: " $3 ", Resource: " $6
                }
            }
        '

aws resourcegroupstaggingapi get-resources | jq '.ResourceTagMappingList[].ResourceARN'

aws resourcegroupstaggingapi get-resources --output json | jq -r '.ResourceTagMappingList[] | select(.ResourceARN | test("^arn:aws:backup:") | not) | { arn: .ResourceARN, tags: (.Tags | map({(.Key): .Value}) | add // {})}' > /tmp/resources.json

--output json \
     --no-paginate \
   | jq -r '
     .ResourceTagMappingList[]
     | select(
         (.ResourceARN | test("^arn:aws:backup:") | not) and
         (.ResourceARN | test("^arn:aws:s3:") | not)
       )
     | {
         arn: .ResourceARN,
         tags: (.Tags | map({(.Key): .Value}) | add // {})
       }
   '



