# how to deploy

## IMPORTANT
since chall running on port 11101, enable firewall to allow incoming connections on port 11101
(not really important though, because competitor could just run it locally and it would work just fine, it is reverse challs after all)

## method 1
run this once in root directory of the challenge\
`cd deploy; docker compose up -d`

## method 2
simply use python by running\
`cd deploy; nohup python3 -m http.server 11101 --directory dist > /dev/null 2>&1 &`\
once in root directory of the challenge

# how to stop
if use docker just run\
`cd deploy; docker compose down`\
if use python just run\
`cd deploy; fg`\
then ctrl + c
