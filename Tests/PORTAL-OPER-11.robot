*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms-57

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-11
...    Test Objective: 
...    Review Approve/reject access request
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. Revoke user role for nta-test then Switch To User ntatest And Request Access
...    Expected result: Access request sent.
...    Step 4. Switch To User tcms_admin And Reject Access Request, then Request Access again
...    Expected result: Access Request rejected.
...    Step 5. Switch To User tcms_admin And Approve Access Request
...    Expected result: Access Request approved.

*** Test Cases ***
Go To Settings
    Go To Settings Page

Revoke User Role
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Revoke User Role    ${user_email_ntatest}

Switch To User ntatest And Request Access
    Switch To User No Role    ${username_ntatest}    ${password_ntatest}
    Request Access

Switch To User tcms_admin And Reject Access Request
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${access_requests_tab}
    Reject Access Requests    ${user_email_ntatest}
    Log    Verify user ntatest need to access request.
    Switch To User No Role    ${username_ntatest}    ${password_ntatest}
    Wait Until Page Contains    You need permission to access projects    timeout=10s
    Request Access

Switch To User tcms_admin And Approve Access Request
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${access_requests_tab}
    Approve Access Requests    rafik.milad@nokia.com
    Log    Verify user ntatest access tcms successfully.
    Switch To User    ${username_ntatest}    ${password_ntatest}
    ${newProjectButton}    GET IDENTIFIERS    myProjectsPage    newProjectButton
    Wait Until Element Is Visible    ${newProjectButton}    timeout=10s















