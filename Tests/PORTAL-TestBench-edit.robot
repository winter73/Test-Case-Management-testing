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

Test Tags           TestBench

Documentation       @Author: QD E2E team
...                 Externalid: PORTAL-TestBench-edit
...                 Test Objective:
...                 Test bench creation and editing requirements
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: Request a project successfully
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: The project is approved successfully
...                 Step 3. Create 3 test cases (SATS-1, SATS98, SATS-495),  add the URL of the robot scripts to the test cases.
...                 Expected result: Test cases are created successfully
...                 Step 4. Create a test bench with an element.
...                 Expected result: Test bench is created successfully
...                 Step 5. Upload max 35 images to test bench for bulk option
...                 Expected result: Max 35 images can be uploaded to test bench 
...                 Step 6. Delete the test bench 
...                 Expected result: Delete the test bench successfully

*** Test Cases ***
Request A Project
    Click Request A Project Button
    Request A Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_visibility_private}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Switch To Admin And Approve The Request
    Switch To User    ${username_runner3}    ${password_runner3}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Add User nta-runner3 As Test Manager
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}

Add Test Case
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

Create Test Bench With An Element
    Select And Click Tab By Name    ${tb_tab_name}
    Click Create Test Bench Button
    Fill Test Bench Details    ${tb_name}
    ${master_key}    Generate Master Key
    Add Test Bench Element    ${tb_element_name}    ${tb_element_product}    ${tb_element_release}    ${tb_element_build}
    Save And Verify Test Bench Created

Upload Max 35 images to test bench for bulk option    
    Edit Test Bench By Name    ${tb_name}
    Upload Bulk Images
    ${error_element_xpath}    GET IDENTIFIERS    createTestBench    exceededError
    ${error_element}    Get WebElement    ${error_element_xpath}
    ${error_message}    Get Text    ${error_element}
    Should Contain    ${error_message}    You have exceeded the limit of 35 files
    Log    Error Detected: ${error_message}

Delete Test Bench
    Delete Test Bench    ${tb_name}
