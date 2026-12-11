# az ad sp create-for-rbac -n "gopalSP" --role contributor --scope /subscriptions/def2cf32-c635-4684-ad00-5703dbddbe44##once you got the service principal you need to arrange the same as environment varaible to be pass in powershell

# $env:ARM_CLIENT_ID = "4d978528-12e2-45bd-abb0-158e1244a6cf"
# $env:ARM_CLIENT_SECRET = "7WW8Q~IJlyR0QA-W2-ruaDDr8iXP~xtHSnmbnaNv"
# $env:ARM_TENANT_ID = "91ea826a-20e0-408f-995f-122365df91f9"
# $env:ARM_SUBSCRIPTION_ID = "73cbb2ca-6092-4ae4-9e58-362b625a3b20"


# ###

# clientid==appid 
# clientsecret=password
# tenantid 
# subscriptionid


# {
#   "appId": "4d978528-12e2-45bd-abb0-158e1244a6cf",
#   "displayName": "anilankemSP",
#   "password": "7WW8Q~IJlyR0QA-W2-ruaDDr8iXP~xtHSnmbnaNv",
#   "tenant": "91ea826a-20e0-408f-995f-122365df91f9"
# }