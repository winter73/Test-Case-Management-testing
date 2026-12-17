*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/Settings.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestBench.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot


Suite Setup         Suite Setup
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid: SIV-TestBench-3
...                 Test Objective:
...                 Clone test bench
...                 Test Steps:
...                 Step 1. Request a private project with RDP ID 4444 and name _project and prefix _pro
...                 Expected result: OK
...                 Step 2. Switch to admin user and approve the request
...                 Expected result: OK
...                 Step 3. Create a test bench with an element. Create new Product with new release for the element.
...                 Expected result: OK
...                 Step 4. Delete the test bench
...                 Expected result: OK
...                 Step 5. Switch to admin user and delete the new product.
...                 Expected result: OK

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

Create Test Bench With New Product Creation
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tb_tab_name}
    Click Create Test Bench Button
    Fill Test Bench Details    ${tb_name}
    ${master_key}    Generate Master Key
    Add Test Bench Element With New Product
    ...    ${tb_element_name}
    ...    ${temp_name}
    ...    ${product_dropdown_value}    
    ...    ${vendor_dropdown_value}     
    ...    ${domain_dropdown_value}
    ...    ${tb_element_release}    
    ...    ${tb_element_build}
    Save And Verify Test Bench Created

Delete The Test Bench
    Delete Test Bench    ${tb_name}

Delete The Product Entry Based On Name
    Switch To User    ${username_runner3}    ${password_runner3}
    Go To Settings Page
    Select And Click Tab By Name     ${products_tab}
    Search And Delete Product   ${temp_name}
    Verify Product Deleted      ${temp_name}

    Log    Go back to Dashboard to delete the project
    Click Element By Locator    settingsPage    backButton

Switch To nta-runner To Delete Project
    Switch To User    ${username_runner}    ${password_runner}

