*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Settings.robot

Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-33

Test Tags    siv

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-GRBAC-3
...                 Test Objective:
...                 Project Creation as Superuser
...                 Test Steps:
...                 Step 1. login to QA environment with my (Superuser) credentials
...                 Expected result: OK
...                 Step 2. Go to settings - user management
...                 Expected result: OK
...                 Step 3. Give Superuser role to nta-runner
...                 Expected result: OK
...                 Step 4. Logout and login with nta-runner
...                 Expected result: OK
...                 Step 5. Check that the button create project is availlable
...                 Expected result: OK
...                 Step 6.    Create a project
...                 Expected result: OK
...                 Step 7. Project should be created
...                 Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Give Superuser Role To nta-runner User
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Grand Role To User    ${user_email_runner}    ${setting_supperuser_role}

Verify User Can Create Project
    Switch To User    ${username_runner}    ${password_runner}
    ${CreateButton}    GET IDENTIFIERS    settingsPage    CreateButton
    Wait Until Element Is Visible    ${CreateButton}    timeout=10s
    Element Should Be Visible    ${CreateButton}

Create New Project 
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Delete Project
    DELETE PROJECT    ${pj_name}

Give User Role To nta-runner User
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Grand Role To User    ${user_email_runner}    ${setting_user_role}