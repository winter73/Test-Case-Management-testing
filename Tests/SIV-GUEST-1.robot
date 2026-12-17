*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-GUEST-1
...                 Test Objective:
...                 Display test case tab correctly
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully...    
...                 Step 3. Add user nta-runner2 as test manager
...                 Expected result: nta-runner2 role is added
...                 Step 4. Open test case tab of project A (Private)
...                 Expected result: Test case tab is open
...                 Step 5. Copy URL
...                 Expected result: Copy URL
...                 Step 6. Verify test case tab
...                 Expected result: Display test case tab correctly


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
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}

Display Test Case Tab by Test Manager
    Switch To User    ${username_runner2}    ${password_runner2}
    Go To    ${url_tc}${pj_prefix}
    Sleep    3s
    Capture Page Screenshot
    Page Should Contain    Test Cases
    #Import Test Case From A File    xmlFileName=${xml_file_name_3case}
    Switch To User    ${username_runner}    ${password_runner}