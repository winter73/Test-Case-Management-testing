*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                     AND    Suite Teardown

#Suite Teardown      Suite Teardown

Metadata            nta_tcid    tcms

Test Tags           integration

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-RUNNER-1
...                 Test Objective:
...                 NTA-Runner - TC_ID order of run
...                 Test Steps:
...                 Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Login with nta-runner, create 3 test cases with URL
...                 Expected result: OK
...                 Step 4. Create test plan
...                 Expected result: OK
...                 Step 5. Download Test Plan Package
...                 Expected result: OK
...                 Step 6. NTA run test case by_tcid
...                 Expected result: OK
...                 Step 7. NTA upload test result
...                 Expected result: OK


*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With Remote Repo
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}
    ...    ${bats_repo_name}
    ...    ${bats_repo_URL}
    ...    ${bats_repo_type}
    ...    ${bats_branch}
    ...    ${bats_vcstoken}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Import Test Case
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    ${srcProject}    Set Variable    MVIOP-SDAN
    Import Test Case From Another Project    ${srcProject}

Update Test Case File Name
    FOR    ${casename}    IN    @{batsCaseList}
        Update Test Cases File Name    ${casename}        
    END

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details With Specific Test Case    ${tp_name}    ${tp_summary}    ${tp_sdp_id}    @{batsCaseList}   

Download Test Plan Package On VM
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    NTA run TC on VM for BATS    ${pj_name}    queue_mode=grouped    report=True

Verify Test Result Pass
    Select And Click Tab By Name    ${te_tab_name}
    Log    Verify test result PASS
    Verify Test Session Result As Expected    ${ts_session_name}    6.1.1.1 Untagged U-interface SFU
    Verify Test Session Result As Expected    ${ts_session_name}    setup SFU
    Verify Test Session Result As Expected    ${ts_session_name}    teardown SFU
