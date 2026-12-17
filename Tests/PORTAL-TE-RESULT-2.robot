*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TE-RESULT-2
...    Test Objective: 
...    Notes in test reulst page is not limited to 256 charactors.
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login as nta-runner, add user nta-runner2 as test manager.
...    Expected result: OK
...    Step 4. Login as nta-runner2 and Import 3 test cases from xml file with url for robot file.
...    Expected result: OK
...    Step 5. Update the results manually. Add defect ID and Notes in test result.
...    Expected result: Verify defect ID and Notes are unhidden. Notes in test result page is not limited to 256 characters.
...    Step 6. Verify notes in test result page is not limited to 256 characters.
...    Expected result: OK

*** Variables ***
${test_run_name}    autorun1
${defect_id}    LTA-11111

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

Switch To nta-runner And Add nta-runner2 As Test Manager
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}

Switch To nta-runner2 And Add Test Case
    Switch To User    ${username_runner2}    ${password_runner2}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats98_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats98_file_url}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case with File URL
    ...    ${sats495_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats495_file_url}

Create Test Plan Test Session And A Test Run
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

    Select And Click Tab By Name    ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created    ${test_session_name}

    Create Test Run Without Create Test Result    ${test_session_name}    ${test_run_name} 

Manually Update Test Result In TCMS 
    ${notes}    Set Variable    Update the results manually. Add defect ID and Notes in test result. Verify defect ID and Notes are unhidden. Notes in test reulst page is not limited to 256 charactors. Update the results manually. Add defect ID and Notes in test result. Verify defect ID and Notes are unhidden. Notes in test reulst page is not limited to 256 charactors.
    Create Test Result For Test Case In Test Run    ${test_session_name}    ${test_run_name}     ${pj_prefix}-1    FAIL    ${defect_id}    ${notes}

Switch to nta-runner to Delete The Project
    Switch To User    ${username_runner}    ${password_runner}