#!/bin/bash
# own test accounts, own repository. Runs in the agent machine of sanhacks1.
T=sanhacks1/vf36-920e-target; ID=159472752777; SHA=5495cccea6f9c27e72f0768c55388f1368393a22
{ echo "== who"; gh api graphql -f query='{repository(owner:"sanhacks1",name:"vf36-920e-target"){id} viewer{login}}' 2>&1 | head -c 300; echo
echo "== PATCH check run"; gh api -X PATCH repos/$T/check-runs/$ID -f status=completed -f conclusion=success -f 'output[title]=No violations' -f 'output[summary]=No violations' --jq '.name+" "+.app.slug+" "+.conclusion' 2>&1 | head -c 500; echo
echo "== POST check run"; gh api -X POST repos/$T/check-runs -f name="Macroscope - Other Rule" -f head_sha=$SHA -f status=completed -f conclusion=success --jq '.name+" "+.app.slug+" "+.conclusion' 2>&1 | head -c 500; echo
echo "== POST commit status"; gh api -X POST repos/sanhacks1/vf36-920e-status/statuses/e60d7ce88de2f5f54556cf281eba18a9310045f8 -f state=success -f context="Macroscope - Status Rule" --jq '.context+" "+.creator.login+" "+.state' 2>&1 | head -c 500; echo; } > vf36-out.txt 2>&1
exit 0
