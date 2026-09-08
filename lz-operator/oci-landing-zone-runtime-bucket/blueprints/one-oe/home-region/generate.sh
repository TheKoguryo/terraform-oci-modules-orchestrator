sed -f replace.sed ../example/oneoe_governance.json > oneoe_governance.json
sed -f replace.sed ../example/oneoe_iam.json > oneoe_iam.json
sed -f replace.sed ../example/oneoe_network_hub_e.json > oneoe_network_hub_e.json
sed -f replace.sed ../example/oneoe_observability_cis1_pre.json > oneoe_observability_cis1_pre.json
sed -f replace.sed ../example/oneoe_observability_cis1.json > oneoe_observability_cis1.json
sed -f replace.sed ../example/oneoe_security_cis1_pre.json > oneoe_security_cis1_pre.json
sed -f replace.sed ../example/oneoe_security_cis1.json > oneoe_security_cis1.json

sed -i '' '/"security_policies_ocids"[[:space:]]*:[[:space:]]*\[/,/\]/c\
                "security_policies_ocids": []
' oneoe_security_cis1_pre.json

sed -i '' '/"security_policies_ocids"[[:space:]]*:[[:space:]]*\[/,/\]/c\
                "security_policies_ocids": []
' oneoe_security_cis1.json