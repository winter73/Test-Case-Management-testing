*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot


Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-31

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-RUN-4
...    Test Objective: 
...    check html report with customer project report with table, image, and attchment
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Add user nta-runner2 as engineer
...    Expected result: OK
...    Step 4. Login with nta-runner2, Import 3 test cases from xml file with url for robot file
...    Expected result: OK
...    Step 5. Create test plan
...    Expected result: OK
...    Step 6. Download test plan in TCMS
...    Expected result: OK
...    Step 7. Manually run of the tests
...    Expected result: OK
...    Step 8. Manually Update Test Result In TCMS, add logs part with image, text and file.
...    Expected result: OK
...    Step 9. Take a report in html format for this test session from TCMS.
...    Expected result: OK
...    Step 10. Switch to nta-runner for project deletion.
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
    Check Project Request Approved     ${pj_name}

Add User nta-runner2 As Engineer
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  
    Add New User to Project    ${username_runner2}    ${user_email_runner2}    ${user_role_manager}

Import Test Cases
    Switch To User    ${username_runner2}    ${password_runner2}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name        ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    Download Test Plan

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}
    Verify Test Session Created         ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Manually Update Test Result In TCMS 
    # ${case_id}=    Extract Test Case IDs

    ${case_id}    Create List
    FOR    ${i}    IN RANGE    1    4
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${case_id}    ${item}
    END
    Log To Console    ${case_id}

    ${result_mapping}=    Create Dictionary
    ...    ${case_id}[0]=FAIL
    ...    ${case_id}[1]=PASS
    ...    ${case_id}[2]=FAIL

    Log    Add logs with text, image and file. 
    
    @{addLogsType}    Create List    Text    Image    File
    Set Results For Test Cases Items Add Logs    ${result_mapping}    @{addLogsType}    image=imageforlogs.png    file=fileforlogs.txt  

Generate A Report In Html Format
    Select And Click Tab By Name        ${te_tab_name}
    Generate A HTML Report    ${tp_name}    ${test_session_name}    111    222    ${tp_name}    @{test_exec_results}

Switch To Project Owner nta-runner For Project Deletion
    Switch To User    ${username_runner}    ${password_runner}


