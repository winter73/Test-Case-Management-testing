# E2E TCMS Tests

## Dependencies
a. Chrome/Chromedriver Installation
```
Download Chrome Browser (Latest)
Download ChromeDriver (MUST match Chrome version)
```
b. Selenium Installation
```
pip install robotframework-seleniumlibrary
```
## Getting started

## To confirm if the latest version of NTA-runner is present within the environment where BATS is being used

```
(bats24.12) andyqiaw@auto-dev:~$ pip list | grep nta-runner
nta-runner                     24.12.0.dev12
(bats24.12) andyqiaw@auto-dev:~$ 

a. Fresh installation:

pip install nta-runner==24.12.5 --extra-index-url https://artifactory-espoo2.int.net.nokia.com/artifactory/api/pypi/ni-nta-pypi-local/simple



b. If the installed NTA-runner is not the latest version, you can upgrade it using the following step:

pip install --pre -U --extra-index-url https://artifactory-espoo2.int.net.nokia.com/artifactory/api/pypi/ni-nta-pypi-local/simple "bats-com-cli>=24.12.0.dev1,<=24.12.0" "bats-com-ssh>=24.12.0.dev1,<=24.12.0" "bats-com-netconf>=24.12.0.dev1,<=24.12.0" "bats-com-netconf-cli>=24.12.0.dev1,<=24.12.0" "bats-com-sdan>=24.12.0.dev1,<=24.12.0" "bats-com-stc>=24.12.0.dev1,<=24.12.0" "bats-com-telnet>=24.12.0.dev1,<=24.12.0" "bats-com-dataframe>=24.12.0.dev1,<=24.12.0" "bats-data-translation>=24.12.0.dev1,<=24.12.0" "bats-log>=24.12.0.dev1,<=24.12.0" "bats-com-pcta>=24.12.0.dev1,<=24.12.0" "bats-com-msg>=24.12.0.dev1,<=24.12.0" "bats-override>=24.12.0.dev1,<=24.12.0" "bats-hlks>=24.12.0.dev1,<=24.12.0" "bats-listener>=24.12.0.dev1,<=24.12.0" "bats-licensing>=24.12.0.dev1,<=24.12.0" "bats-library>=24.12.0.dev1,<=24.12.0" "bats-com-brtg>=24.12.0.dev1,<=24.12.0" "bats-com-iperf>=24.12.0.dev1,<=24.12.0" "bats-com-voicecard>=24.12.0.dev1,<=24.12.0" "bats-com-report>=24.12.0.dev1,<=24.12.0" "bats-com-octopus>=24.12.0.dev1,<=24.12.0" "bats-infra-driver>=24.12.0.dev1,<=24.12.0" "bats-com-brtg-client>=24.12.0.dev1,<=24.12.0" "bats-com-hdm>=24.12.0.dev1,<=24.12.0" "bats-ygen>=24.12.0.dev1,<=24.12.0"
```

## Integrating with TCMS

```
(bats24.12) andyqiaw@auto-dev:~$ nta config new
 Setting up global NTA Config
 NTA Config exists - overwrite? [Y/n]: Y
ℹ First Name: Andy
ℹ Last Name: Wang
✉ Email Address: andy_qiang.wang@nokia.com
ℹ Is TCMS Present? [Y/n]: y
 TCMS API Endpoint [https://nta.int.net.nokia.com/]: https://nta-qa.int.net.nokia.com/
 Verify SSL/TLS? [Y/n]: n
 Request TCMS API Key from Identity Provider? [y/N]: y
 Password: 
Repeat for confirmation: 
 Successfully saved NCF configuration at: /home/andyqiaw/.nta/config.yml
(bats24.12) andyqiaw@auto-dev:~$ 

Note: Password is your CSL password.



          # if use dev-container, use parameter "--local" to save the config file to current workspace;  Without "--local" , the file is saved to default /home/vscode/.nta/  and disappears during next dev container rebuild.

vscode@docker-host:/workspaces/case_dev$ nta config new --local
📝 Setting up local NTA Config
ℹ First Name: Willy
ℹ Last Name: Yang
✉ Email Address: willy.yang@nokia.com
ℹ Is TCMS Present? [Y/n]: y
🌐 TCMS API Endpoint [https://nta.int.net.nokia.com/]: https://nta-qa.int.net.nokia.com/
🔐 Verify SSL/TLS? [Y/n]: n
🔑 Request TCMS API Key from Identity Provider? [y/N]: y
🔑 Password: 
Repeat for confirmation: 
👌 Successfully saved NCF configuration at: /workspaces/case_dev/config.yml

          # Then the file can be accessed from out side of the container.

willyy@docker-host:~/case_dev$ pwd
/home/willyy/case_dev
willyy@docker-host:~/case_dev$ ls
bats  config.yml  license.dat  nta_runner.log  results  singtel-swift
```

## Creating a Test Plan on TCMS Web GUI

- [ ] [TCMS Link](https://nta-qa.int.net.nokia.com/)

a. Test Plan create

b. Add Test Cases

c. To choose Test Cases for your Test Plan in TCMS

## To pull the NTA package, follow the steps below
a. Create a directory named ntarunner
```
 mkdir ntarunner
```

b. Get Test Plan ID in TCMS

c. Pull NTA package
```
(bats24.12) andyqiaw@auto-dev:~/ntarunner$ nta pkg pull 677750fb21b26575671ddcd9
✔        Downloaded 0/37 test cases.                                                                                                             
✔        Generated 'ntapkg.yml' manifest                                                                                                         
(bats24.12) andyqiaw@auto-dev:~/ntarunner$ 
```

d. To edit the ntapkg.yml file and update the specified keys
```
(bats24.12) andyqiaw@auto-dev:~/ntarunner$ ls
677750fb21b26575671ddcd9.json  nta_runner.log  ntapkg.yml  robots
(bats24.12) andyqiaw@auto-dev:~/ntarunner$ 
```
   Change files dir to current directory

   Add that the following keys: 
   ```
  execution_type: "Customer PostSales"

  execution_reason: "NTA Core & Domain"

  execution_purpose: "Regression Testing"

  testsession: NS-Test
  ```
## Create an env file contains some env used in BATS, and some other env used in NTA runner

To generate an nta.env file using the command "nta env bats"
   ```
   (bats24.12) andyqiaw@auto-dev:~/ntarunner$ ls
               677750fb21b26575671ddcd9.json  nta.env  nta.env.bak  nta_runner.log  ntapkg.yml  robots
   (bats24.12) andyqiaw@auto-dev:~/ntarunner$ 
   Update env parameters in nta.env file
   ```

## Go to robots directory to run test case
    ```
   (bats24.12) andyqiaw@auto-dev:~/ntarunner/robots$ ls
         NS_AccessDomain   NS_TransportDomain  Setup               cpe_band.robot     keywords.robot      parameters.yaml  utils.py
         NS_SliceCreation  Resources           corteca_restapi.py  iperf_keywords.py  nsp_tsc_restapi.py  ssh-key.pem
   (bats24.12) andyqiaw@auto-dev:~/ntarunner/robots$ 

    Run a test case by using –tcid.

   (bats24.12) andyqiaw@auto-dev:~/ntarunner/robots$ nta -v run -m ../ntapkg.yml --tcid NSA-9 --queue grouped --upload
   ```

## Run test case in local git repo
In last step, we can run test case in "robots". Sometimes, as a case developer, you may need to debug test case and keep updating it, in this situation,  it's better to work under a git repo and track the change.

Based on last step:
   ```
    cd /path/to/git_repo
 
    nta -v run -m /path/to/ntapkg.yml --tcid NSA-9 --queue grouped --upload
   ```