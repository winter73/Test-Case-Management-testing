*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestBench.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot

Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-PORTAL-ATTACHMENT-1
...                 Test Objective:
...                 Upload Attachment on Project
...                 Test Steps:
...                 Step 1. Request a private project and name _project 1 and prefix _pro1
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Login with nta-runner, create 3 test cases and add robot scripts to the test cases
...                 Expected result: Test case imported successfully
...                 Step 4. Create a Test session and then a Test Run
...                 Expected result: Test session added successfully
...                 Step 5. Edit project and upload attachments (try with all supported file extensions)
...                 Expected result: Test session added successfully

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

Import Test Cases
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Import Test Case From A File    xmlFileName=${xml_file_name_3case}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Fill Test Plan Details    ${tp_name}    ${tp_summary}    RDP_ID=${tp_sdp_id}

Add Test Session
    Select And Click Tab By Name        ${te_tab_name}
    Open And Create Test Session    ${test_session_name}    ${tp_name}    ${ts_type}    ${ts_reason}    ${ts_purpose}    ${ts_rdp_id}  
    Verify Test Session Created         ${test_session_name}

Add Test Run
    Create Test Run    ${test_session_name}

Edit project and upload attachments
    Upload Attachment On Project    
    ...    test.csv    test.docx    test.env    test.html    test.ini
    ...    test.jpg    test.json    test.log    test.pdf    test.png
    ...    test.py    test.robot    test.tar.gz    test.txt    test.xlsx
    ...    test.xml    test.yaml    test.yml    test.zip