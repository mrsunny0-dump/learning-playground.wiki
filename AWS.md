EC2 instance
EC2
Instance
Connect
Copy and past ssh code

```bash
cat stack/parse-dashboard/config.json
```

PARSER

https://parseplatform.org/


```bash
ssh -i "android-playground.pem" root@ec2-54-209-76-31.compute-1.amazonaws.com

# or

ssh -i "android-playground.pem" bitnami@ec2-54-209-76-31.compute-1.amazonaws.com
```

```txt
Connection method
A standalone SSH client 
Session Manager 
EC2 Instance Connect (browser-based SSH connection) 

To access your instance:
Open an SSH client. (find out how to connect using PuTTY)
Locate your private key file (android-playground.pem). The wizard automatically detects the key you used to launch the instance.
Your key must not be publicly viewable for SSH to work. Use this command if needed:
chmod 400 android-playground.pem
Connect to your instance using its Public DNS:
ec2-54-209-76-31.compute-1.amazonaws.com

Example:
ssh -i "android-playground.pem" root@ec2-54-209-76-31.compute-1.amazonaws.com
Please note that in most cases the username above will be correct, however please ensure that you read your AMI usage instructions to ensure that the AMI owner has not changed the default AMI username.
```

Go to Instance > Actions > Instance Settings > Get System Logs > 
```bash
[   19.681546] bitnami[491]: #########################################################################
[   19.690476] bitnami[491]: #                                                                       #
[   19.698338] bitnami[491]: #        Setting Bitnami application password to '8tz3Ni80CPYL'         #
[   19.706617] bitnami[491]: #        (the default application username is 'user')                   #
[   19.712905] bitnami[491]: #                                                                       #
[   19.721167] bitnami[491]: #########################################################################
```

```bash
# get config files
cat ~/stack/parse-dashboard/config.json

# output 
{
  "apps": [
    {
      "serverURL": "http://54.209.76.31/parse",
      "appId": "myappID",
      "masterKey": "8tz3Ni80CPYL",
      "appName": "MyDashboard"
    }
  ],
  "users": [
    {
      "user": "user",
      "pass": "8tz3Ni80CPYL"
    }
  ]
}
```
stack/parse/config.json
get serverURL `http://54.209.76.31/app`
Username: user
Password is: 8tz3Ni80CPYL

How to install parse: https://www.back4app.com/docs/android/parse-android-sdk

