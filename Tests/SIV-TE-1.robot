*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/TestExecutions.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid
Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-TE-1
...    Test Objective: 
...    Create - Delete Global Test Report Templates
...    Test Steps:
...    Step 1 go to settings
...    Expected result: Go to settings
...    Step 2. Go to Global Report Template tab
...    Expected result: Go to Global Report Template tab
...    Step 3. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: Request a project successfully
...    Step 4. Switch to admin user and approve the request
...    Expected result: The project is approved successfully
...    Step 5. Login with nta-runner, create 3 test cases with robot scripts 
...    Expected result: Test case imported successfully
...    Step 6. Create test plan
...    Expected result: Test plan added successfully
...    Step 7. Create a test session and then a test run
...    Expected result: Test session added successfully
...    Step 8. Download Test Plan Package
...    Expected result: Test Plan Package downloaded successfully
...    Step 9. NTA run test case  
...    Expected result: NTA run test case successfully
...    Step 10. login to QA environment as tcms-admin
...    Expected result: Login QA environment as tcms-admin
...    Step 11. Create a new report template for test execution
...    Expected result: Report template is created
...    Step 12. Use this created new report
...    Expected result: New report is created

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create A New Global Report Template
    Select And Click Setting Tab By Name     ${Global_report_template}
    Create New Global Report Template    ${global_report_name}    Type=Test execution    Kind=DOCX

Request A Project
    Switch To User    ${username_runner}    ${password_runner}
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
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xmlFileName_3case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Download Test Plan Package
    ${plan_id}    Get Plan ID
    NTA Download TP_pkg on VM    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}

NTA Run Test Cases On VM And Upload Test Results
    NTA Run TC On VM    ${pj_name}

Generate A Report with Global Template
    Select And Click Tab By Name    ${te_tab_name}
    @{test_exec_results}    Create List    PASS    FAIL    SKIP    NOT RUN
    Generate A DOCX Report with Global Template  ${tp_name}    111    222    ${tp_name}    ${template_Global}    @{test_exec_results}    

Switch To Admin And Delete The Report Template
    Switch To User    ${username_admin}    ${password_admin}
    Go To Settings Page
    Select And Click Setting Tab By Name     ${Global_report_template}
    Delete Global Report Template    ${global_report_name}

    Switch To User    ${username_runner}    ${password_runner}
