*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Test Tags           siv    customertcid

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TC-CUST-TCID
...    Test Objective: 
...    Defect ID display in Test Result page
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login as nta-runner, add test case with customer tcid
...    Expected result: OK
...    Step 4. Edit test case and delete customer tcid
...    Expected result: Verify update success

*** Variables ***
${customer_tcid}    Customer-TC-1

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
    Add A Test Case with CustomerTCID
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${customer_tcid}
    Click Test Case    ${pj_prefix}-1
    Edit Test Case And Update CustomerTCID    ${EMPTY}