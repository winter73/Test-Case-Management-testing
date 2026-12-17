*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot
Resource    ../Pages/AllProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-61

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-TP-3
...    Test Objective: 
...    Create milestone in test plan and verify .check counters in dashboard for test cases
...    Test Steps:
...    Step 1. Login to QA environment with nta-runner credentials
...    Expected result: OK
...    Step 2. Request a customer project with RDP ID 4444 and name _projectxxx
...    Expected result: OK
...    Step 3. Switch to admin user and approve the request
...    Expected result: OK
...    Step 4. Switch to nta-runner
...    Expected result: OK
...    Step 5. Import test case from xml, create 3 test cases (SATS-1, SATS98, SATS-495)
...    Expected result: OK
...    Step 6. Create test plan, create milestone with type=testcase, percentage=20%
...    Expected result: OK
...    Step 7. Create a Test session and then a Test Run
...    Expected result: OK
...    Step 8. NTA pull package and run test
...    Expected result: OK
...    Step 9. Create a report for the last run from runner
...    Expected result: OK
...    Step 10. Check the milestone state is achieved
...    Expected result: OK
...    Step 11. Check passed counter in testplan in dashboard page
...    Expected result: OK
...    Step 12. Delete The Milestone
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

Switch To nta-runner Create Milestone With type=testcase And percentage=20%
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Create Milestone in Dashboard    ${milestone_name1}    Percentage    20

Add Test Case 
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}   

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    NTA Run TC On VM    ${pj_name}

Generate A Report
    Select And Click Tab By Name    ${te_tab_name}
    Generate A DOCX Report    ${tp_name}    ${ts_session_name}    111    222    ${tp_name}    @{test_exec_results}

Switch To User tcms_admin And Refresh Milestone
    Select And Click Tab By Name    ${te_tab_name}
    Switch To User    ${username_admin}    ${password_admin}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Select And Click Tab By Name    ${dashboard_tab_name}
    Refresh Milestone Schedule

Check the milestone state in Dashboard
    Select And Click Tab By Name    ${dashboard_tab_name}
    Verify Dashboard Milestone Element Colour Green     ${ms_green_color}    ${ms_red_color}
    Switch To User    ${username_runner}    ${password_runner}

# Check Passed Counter In Testplan In Dashboard Page
#     HomePageFunctions-Search-And-Open-Project    ${pj_name}
#     Select And Click Tab By Name    ${dashboard_tab_name}
#     ${count}=    Extract Passed Counts
#     Should Be Equal As Strings    ${count}    3 

# Delete The Milestone
#     Delete The Milestone In Dashboard