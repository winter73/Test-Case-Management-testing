*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/Dashboard.robot
Resource            ../Pages/Settings.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Test Tags           portal    audit-log

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-AUDIT-LOG-2
...                 Test Objective:
...                 Audit Log functionality - Verify adding user role changes are logged correctly
...                 Test Steps:
...                 Step 1. Login to TCMS with nta-runner credentials and request a private project with RDP ID
...                 Expected result: OK
...                 Step 2. Login with admin and approve project
...                 Expected result: OK
...                 Step 3. Login with nta-runner, open project dashboard, add nta-runner-2 as test manager
...                 Expected result: OK
...                 Step 4. Open Audit log page then search for the update log of that project with Fields change filter 
...                 is "Users role", open the audit log detail and verify all the changes are displayed correctly
...                 Expected result: OK

*** Test Cases ***
Request A Private Project With RDP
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
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch To nta-runner And Add Test Manager
    [Documentation]    Login with nta-runner and add nta-runner-2 as test manager
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}

    # Add nta-runner-2 as test manager
    Add New User to Project
    ...    ${username_runner2}
    ...    ${user_email_runner2}
    ...    ${user_role_manager}

Open Audit Log And Verify User Role Changes
    [Documentation]    Open Audit log page, search for the update log with "Users role" filter and verify the changes are displayed correctly
    Verify User Role Addition In Audit Log
    ...    ${pj_prefix}
    ...    ${username_runner2}
    ...    ${user_role_manager}

    # Close the audit log detail modal
    Close Audit Modal