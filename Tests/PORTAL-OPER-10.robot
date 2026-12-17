*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-48

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-10
...    Test Objective: 
...    Create - Edit - Delete user role
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. create an User Role
...    Expected result: OK
...    Step 4. Grant this user role 
...    Expected result: OK
...    Step 5. Revoke this user role
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Search And Grant User Role
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Search And Grant User Role    ${user_email_runner2}    ${setting_supperuser_role}

Revoke User Role
    Revoke User Role    ${user_email_runner2}

Grant User Role Back To User
    Search And Grant User Role    ${user_email_runner2}    ${setting_user_role}








