*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Settings.robot

Suite Setup    Suite Setup for Admin
Suite Teardown    Suite Teardown

Metadata            nta_tcid    tcms-42

Test Tags    siv

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-GRBAC-5
...                 Test Objective:
...                 Project creation - with the same name from 2 different users
...                 Test Steps:
...                 Step 1. login to QA environment with my (Superuser) credentials
...                 Expected result: OK
...                 Step 2. Go to settings - user management
...                 Expected result: OK
...                 Step 3. Give user role to nta-runner user
...                 Expected result: OK
...                 Step 4. Give user role to nta-runner2
...                 Expected result: OK
...                 Step 5. Logout and login with nta-runner
...                 Expected result: OK
...                 Step 6. Check that the button create project is not availlable, only the request project button
...                 Expected result: OK
...                 Step 7. Request a project creation with name 1project1
...                 Expected result: OK
...                 Step 8. Check that the requested project is shown on the requested projects
...                 Expected result: OK
...                 Step 9. Logout and login with nta-runner2
...                 Expected result: OK
...                 Step 10. Request a project creation with name 1project1
...                 Expected result: OK
...                 Step 11. An admin should not be able to accept the two project creation becuse of the same name
...                 Expected result: OK


*** Test Cases ***
Go To Settings
    Go To Settings Page

Give User Role To nta-runner
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Grand Role To User    ${user_email_runner}    ${setting_user_role}

Give User Role To nta-runner2
    Grand Role To User    ${user_email_runner2}    ${setting_user_role}

Verify User nta-runner Can Request Project But Cannot Create Project
    Switch To User    ${username_runner}    ${password_runner}
    ${RequestProject}    GET IDENTIFIERS    settingsPage    RequestProjectButton
    Wait Until Element Is Visible    ${RequestProject}    timeout=10s
    Element Should Be Visible    ${RequestProject}

    ${CreateProject}    GET IDENTIFIERS    settingsPage    CreateProjectButton
    Run Keyword And Expect Error    *    Element Should Be Visible    ${CreateProject}
    Element Should Not Be Visible    ${CreateProject}

Request A Project By nta-runner
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Verify The Requested Project Is In Requested Project List
    Verify My Project Requests    ${pj_name}

Verify User nta-runner-2 Can Request Project But Cannot Create Project
    Switch To User    ${username_runner2}    ${password_runner2}
    ${RequestProject}    GET IDENTIFIERS    settingsPage    RequestProjectButton
    Wait Until Element Is Visible    ${RequestProject}    timeout=10s
    Element Should Be Visible    ${RequestProject}

    ${CreateProject}    GET IDENTIFIERS    settingsPage    CreateProjectButton
    Run Keyword And Expect Error    *    Element Should Be Visible    ${CreateProject}
    Element Should Not Be Visible    ${CreateProject}
    sleep    3s

Request A Project By nta-runner2
    Click Request A Project Button
    Run Keyword And Ignore Error
    ...    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Verify The Requested Project Is Existed
    Verify Project Request Is Exist    ${error_message}
