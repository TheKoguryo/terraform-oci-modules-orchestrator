# 구성 준비

## Cloud Guard 활성화

1. https://cloud.oracle.com/cloud-guard에 접속합니다.

2. 아래와 같이 설정하여 활성화합니다.

- Select a region: Home
- Compartments to monitor: None

## Hub Model 중 Hub E를 사용할 예정입니다.

https://github.com/oci-landing-zones/oci-landing-zone-operating-entities/blob/master/blueprints/one-oe/runtime/one-stack/one_oe_hub_e.md

## 여러 유저 실습시 고려사항
cmp-landingzone 하위에 모든 자원 만듬
여러 유저가 사용하려면, cmp-landingzone의 compartment, iam policy 등을 어떻게 할지 생각해야 함

# One-OE + Hub E

## Home Region에 설치

https://cloud.oracle.com/resourcemanager/stacks?region=ap-osaka-1

1. Create stack 선택

2. Working directory (to run Terraform): rms-facade 선택

3. oneoe_network_hub_e_home_region

4. 
Configurations Source: ocibucket
OCI Bucket Name: oci-landing-zone-runtime-bucket
Configuration Files:
- blueprints/one-oe/home-region/oneoe_iam.json
- blueprints/one-oe/home-region/one-oe/oneoe_governance.json
- blueprints/one-oe/home-region/one-oe/oneoe_network_hub_e.json
- blueprints/one-oe/home-region/one-oe/oneoe_security_cis1_pre.json
- blueprints/one-oe/home-region/one-oe/oneoe_observability_cis1_pre.json

5. Output Files
Save Output?: 체크
OCI Object Prefix: runtime/one-oe/home-region/output

uncheck Run apply