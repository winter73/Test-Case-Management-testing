*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup
Suite Teardown        Suite Teardown


Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-NOTACCESS-1
...                 Test Objective:
...                 Warning dialog is displayed 
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Open test case tab of project A (Private)
...                 Expected result: Test case tab is open
...                 Step 4. Copy URL
...                 Expected result: Copy URL
...                 Step 5. Login with another account which is not a member of Project A and open the URL
...                 Expected result: Warning dialog is displayed 


*** Test Cases ***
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

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved     ${pj_name}

Login with Another Account Which Is Not A Member Of Project A And Open The URL
    Switch To User    ${username_runner2}    ${password_runner2}
    Go To    ${url_tc}${pj_prefix}
    ${warning}     GET IDENTIFIERS     createTestCase    warningMessage
    Wait Until Element Is Visible    ${warning}    timeout=30s
    ${WarningMessage}    GET IDENTIFIERS    createTestCase     warningMessageDetail
    ${message}=    Get Text    ${WarningMessage}
    Log    Warning Dialog Text: ${message}
    Click Element By Locator    settingsPage    AccessWarnOKBtn