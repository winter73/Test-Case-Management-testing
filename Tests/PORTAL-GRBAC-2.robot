*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Settings.robot

Suite Setup       Suite Setup for Admin
Suite Teardown    Suite Teardown

Metadata            nta_tcid    tcms-60

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-GRBAC-2
...                 Test Objective:
...                 Project Rejection as User
...                 Test Steps:
...                 Step 1. login to QA environment with my (Superuser) credentials
...                 Expected result: OK
...                 Step 2. Go to settings - user management
...                 Expected result: OK
...                 Step 3. Give user role to nta-runner user
...                 Expected result: OK
...                 Step 4. Logout and login with nta-runner
...                 Expected result: OK
...                 Step 5. Check that the button create project is not availlable, only the request project button
...                 Expected result: OK
...                 Step 6. Request a project creation
...                 Expected result: OK
...                 Step 7. Check that the requested project is shown on the requested projects
...                 Expected result: OK
...                 Step 8. An admin reject the project creation
...                 Expected result: OK

*** Test Cases ***
Go To Settings
    Go To Settings Page

Give User Role To nta-runner User
    # Select And Click Tab By Name    ${users_management}
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Grand Role To User    ${user_email_runner}    ${setting_user_role}

Verify User Cannot Create Project
    Switch To User    ${username_runner}    ${password_runner}
    ${create_project}    GET IDENTIFIERS    settingsPage    CreateProjectButton
    Run Keyword And Expect Error    *    Element Should Be Visible    ${create_project}
    Element Should Not Be Visible    ${create_project}

Request A Project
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

Switch To Admin And Reject The Request
    Switch To User    ${username_admin}    ${password_admin}
    Reject Project Request    ${pj_name}

Switch To nta-runner And Check Project Is Rejected
    Switch To User    ${username_runner}    ${password_runner}
    Check Project Request Rejected    ${pj_name}
