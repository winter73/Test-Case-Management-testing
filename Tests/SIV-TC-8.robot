*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

# Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-22

Test Tags    siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-TC-8
...    Test Objective: 
...    Add version
...    Test Steps:
...    Step 1. Login with admin to QA environment
...    Expected result: OK
...    Step 2. Create a customer project with RDP ID 4444 and name _projectxxx
...    Expected result: OK
...    Step 3. Import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 4. Select one test case to edit. right click add version
...    Expected result: OK
...    Step 5. In test case detail window, select version2 and set active
...    Expected result: OK
...    Step 6. Edit test case in summary and add text "version2"
...    Expected result: OK
...    Step 7. Create test plan
...    Expected result: OK
...    Step 8. NTA pull package and run test
...    Expected result: OK
...    Step 9. Create a report for the last run from runner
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

Switch To nta-runner
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}  

Add Test Case
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Edit One Test Case To Add Version
    Click Element By Locator    createTestCase    arrowExpand
    ${arrowCollapse}    GET IDENTIFIERS    createTestCase    arrowCollapse
    Wait Until Page Contains Element    ${arrowCollapse}

    Right Click Test Case    sats_1_cpu_utilization
    Click Element By Locator    createTestCase    TC_AddVersionButton
    Wait Until Page Contains    Test case version added successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case version added successfully.    timeout=10s

Select Version2 And Set Active
    Select Test Case Version and set active     sats_1_cpu_utilization    2    SATS

Edit Test Case To Add Text version2
    Edit Test Case And Add Text    append_text=${append_text}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    NTA Run TC On VM    ${pj_name}    report=True

Generate a report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}