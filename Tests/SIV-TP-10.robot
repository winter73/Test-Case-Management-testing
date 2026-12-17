*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Library    DateTime 

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown    

Test Tags           integration

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-9
...    Test Objective: 
...    Run Tests on VM
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner, add 3 test cases from another project
...    Expected result: OK
...    Step 4. Create test plan and Create 2nd testset with 2 test cases.
...    Expected result: OK
...    Step 5.  Create a Test session with testset2.
...    Expected result: OK
...    Step 6. edit test plan and sort test cases in testset2 by drag and drop.
...    Expected result: OK
...    Step 7. Sync manifest in test session and verify the order of testset2.
...    Expected result: OK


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

Add Test Case
    Switch To User    ${username_runner}    ${password_runner}
    ${srcProject}    Set Variable    SATS_Remote_ATC
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Set
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_17-12-57-376921
    Select And Click Tab By Name    ${tp_tab_name}
    Update Test Plan And Add Test Set    

Add Test Session
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created    ${test_session_name}

Update Test Plan and Sort Test Cases in Test Set 
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name    ${tp_tab_name}
    Update Test Plan And Sort Test Cases In Test Set    ${pj_prefix}-3    ${pj_prefix}-1
    # Update Test Plan And Sort Test Cases In Test Set    _PRO_2026-01-29_10-13-17-585846-3    _PRO_2026-01-29_10-13-17-585846-1

Sync Manifest in Test Session
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name    ${te_tab_name}
    Sync Manifest in Test Session


Download test plan package and NTA run test cases on VM
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name        ${tp_tab_name}
    Click Element By Locator    createTestPlan     testPlanList
    Select Target Test Plan    ${tp_name}
    ${plan_id}    Get Plan ID
    Select And Click Tab By Name        ${te_tab_name}
    NTA Download TP_pkg on VM With Specify Test Session ID    ${plan_id}    ${test_session_name}    ${pj_name}

    # NTA Run Test Cases On VM And Upload Test Results And Upload Test Result
    NTA run TC on VM with testset    ${pj_name}    ${test_set_name}    report=True

Verify Test Result Pass
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name    ${te_tab_name}
    View Test Session    ${test_session_name}
    Verify Test Session Result As Expected    ${test_session_name}    Utilization
    Verify Test Session Result As Expected    ${test_session_name}    uptime

Verify Test execution time
    # HomePageFunctions-Search-And-Open-Project     _project_2026-01-29_10-13-17-585846
    Select And Click Tab By Name    ${te_tab_name}
    ${util_time}=    Verify Test Session ExecutionTime As Expected
    ...    ${test_session_name}
    ...    Utilization
    ...    :
    log    Utilization execution time: ${util_time}

    Select And Click Tab By Name    ${tp_tab_name}
    Select And Click Tab By Name    ${te_tab_name}
    sleep    2s
    ${uptime_time}=    Verify Test Session ExecutionTime As Expected
    ...    ${test_session_name}
    ...    uptime
    ...    :
    log    uptime execution time: ${uptime_time}


    ${util_dt}=      Convert Date    ${util_time}    date_format=%d-%m-%Y %H:%M:%S    result_format=datetime
    ${uptime_dt}=    Convert Date    ${uptime_time}    date_format=%d-%m-%Y %H:%M:%S    result_format=datetime

    Should Be True    $util_dt > $uptime_dt
    ...    msg=Utilization execution time should be earlier than uptime (util: ${util_dt}, uptime: ${uptime_dt})


