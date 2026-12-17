*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/Settings.robot
Resource            ../Pages/AllProjectPage.robot

Suite Setup         Suite Setup
# Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
# ...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-15

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PROJ-ROLES-2
...                 Test Objective:
...                 Superuser have same right with admin for project edit
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: Test case imported successfully
...                 Step 4. Create test plan
...                 Expected result: Test plan created successfully
...                 Step 5. Create test session and test run
...                 Expected result: Test session created successfully
...                 Step 6. Update the project summary
...                 Expected result: The project summary can be updated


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
    Check Project Request Approved    ${pj_name}

Switch To nta-runner And Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xmlFileName_3case}  

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Sleep    4s
    Verify Test Session Created    ${test_session_name}
    Sleep    5s

Add Test Run
    Create Test Run    ${test_session_name} 

Switch To NTA-runner2 As Superuser
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Tab By Name     ${users_management_tab}
    Search And Grant User Role    ${user_email_runner2}    ${setting_supperuser_role}    ${setting_supperuser_role}

Update The Project Summary
    Switch To User    ${username_runner2}    ${password_runner2}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Edit Project Summary     Update The Project Summary
