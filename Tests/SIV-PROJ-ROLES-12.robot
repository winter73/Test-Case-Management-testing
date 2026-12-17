*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestBench.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-21

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid:  SIV-PROJ-ROLES-12
...                 Test Objective:
...                 Guest user can leave the project
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login TCMS, go to the dashboard which current user have guest role
...                 Expected result: Another user is added as guest role successfully
...                 Step 4. Click icon to "leave project"
...                 Expected result: User can leave project successfully


*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility_private}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_runner3}    ${password_runner3}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Add User nta-runner2 As Test Manager
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_guest}

Leave Project
    Switch To User    ${username_runner2}    ${password_runner2}
    Leave Project
    Switch To User    ${username_runner}    ${password_runner}