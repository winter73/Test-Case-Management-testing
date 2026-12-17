*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Settings.robot

Suite Setup    Suite Setup for Admin
Suite Teardown    Suite Teardown

Metadata            nta_tcid    tcms-53

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-GRBAC-8
...                 Test Objective:
...                 Project creation - Project prefix is already existed
...                 Test Steps:
...                 Step 1. login to QA environment with my (Superuser) credentials
...                 Expected result: OK
...                 Step 2. Go to settings - user management
...                 Expected result: OK
...                 Step 3. Give user role to nta-runner user
...                 Expected result: OK
...                 Step 4. Logout and login with nta-runner
...                 Expected result: OK
...                 Step 5. Check that the button create project is not available, only the request project button
...                 Expected result: OK
...                 Step 6. Request a project creation with name prefix 1 project 1 (which is already existed as project prefix)
...                 Expected result: OK
...                 Step 7. Check that the requested project is shown on the requested projects
...                 Expected result: OK
...                 Step 8. Fail to submit the request due to prefix already in use
...                 Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Give User Role To nta-runner
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Grand Role To User    ${user_email_runner}    ${setting_user_role}

Verify User nta-runner Can Request Project But Cannot Create Project
    Switch To User    ${username_runner}    ${password_runner}
    ${RequestProject}    GET IDENTIFIERS    settingsPage    RequestProjectButton
    Wait Until Element Is Visible    ${RequestProject}    timeout=10s
    Element Should Be Visible    ${RequestProject}

    ${CreateProject}    GET IDENTIFIERS    settingsPage    CreateProjectButton
    Run Keyword And Expect Error    *    Element Should Be Visible    ${CreateProject}
    Element Should Not Be Visible    ${CreateProject}

Request A Project With An Existing Prefix
    Click Request A Project Button
    ${ProjectPrefix}    Set Variable    _andy_test_10
    Run Keyword And Ignore Error
    ...    Request A Project With RDP
    ...    ${ProjectPrefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Verify Prefix already in use
    ${Prefix_duplicate}    GET IDENTIFIERS    createProject    prefixDuplicate
    Wait Until Element Is Visible    ${Prefix_duplicate}    timeout=15s
