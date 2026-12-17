*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup for Admin
Suite Teardown        Run Keywords    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-NOTACCESS-3
...                 Test Objective:
...                 Warning dialog is displayed 
...                 Test Steps:
...                 Step 1.  Login to web with account has no role
...                 Expected result: Login to web with account has no role
...                 Step 2.  Click request access without fill justification 
...                 Expected result: Require warning text will show, no request sent


*** Test Cases ***
Go To Settings
    Go To Settings Page

Revoke User Role
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Revoke User Role    ${user_email_runner2}

Click Request Access Without Fill Justification
    Switch To User    ${username_runner2}    ${password_runner2}
    Request Access Without Justification 

Grant Back User Role
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Search And Grant User Role    ${user_email_runner2}    ${setting_user_role}