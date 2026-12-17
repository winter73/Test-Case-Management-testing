*** Settings ***
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot

Suite Setup         Suite Setup for Admin
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
 ...                   AND    Suite Teardown

Test Tags           testplan-import

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-TP-IMPORT-1
...    Test Objective:
...    Import test planfrom public project
...    Test Steps:
...    Step 1. login to QA environment, create a public project
...    Expected result: OK
...    Step 2. Add test case
...    Expected result: OK
...    Step 3. Add test plan with test set and attachment
...    Expected result: OK
...    Step 4. Switch to nta-runner, request a private project
...    Expected result: OK
...    Step 5. Switch to admin, approve project
...    Expected result: OK
...    Step 6. Switch to nta-runner, open project and test plan tab
...    Expected result: OK
...    Step 7. Import test plan from public project
...    Expected result: OK
...    Step 8. Verify test plan is imported success
...    Expected result: OK
...    Step 9. Verify test case is imported success
...    Expected result: OK
...    Step 10. Delete the private project
...    Expected result: OK

*** Test Cases ***
Create A Project
    Click Create New Project Button
    Create New Project With Details
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    Standardized
    ...    Public
    ...    ${pj_domain}
    ...    ${pj_summary}
    Sleep    3s
    Click Create Button    createProject    projectNextButton
    Wait Until Page Contains    Project added successfully    timeout=20s
    Wait Until Page Does Not Contain    Project added successfully    timeout=30s

Add Test Case
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_robot_file}
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${sats98_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${tc_template}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats98_robot_file}

Add Test Plan
    Select And Click Tab By Name    ${tp_tab_name}
    Create Test Plan Button
    Create Test Plan With Test Set And Attachment    ${tp_name}    ${tp_summary}   Test Set AT    ${file_name_pic}    ${tp_sdp_id}

Switch To Nta-runner And Request Private Project
    Switch To User    ${username_runner}    ${password_runner}
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}_1
    ...    ${pj_name}_1
    ...    ${pj_template}
    ...    ${pj_visibility}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}_1
    Check Project Request Approved     ${pj_name}_1

Switch To Nta-runner And Open Test Plan Tab
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}_1
    Select And Click Tab By Name        ${tp_tab_name}

Import Test Plan From Other Project
    Click Import Test Plan From Other Project Button
    Search And Import Test Plan From Other Project    ${pj_name}    ${tp_name}

Verify Test Plan Imported Success
    Verify Test Plan Imported Success    ${tp_name}    Test Set AT    ${file_name_pic}

Verify Test Case Imported Success
    Select And Click Tab By Name        ${tc_tab_name}
    Sleep    5s
    Verify Test Case Number Is As Expected    2

Delete Project 1
    DELETE PROJECT    ${pj_name}_1

Switch To Admin
    Switch To User    ${username_admin}    ${password_admin}




