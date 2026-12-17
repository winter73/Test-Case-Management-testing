*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestBench.robot


Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-39

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-6
...    Test Objective: 
...    Create - Edit - Delete Product
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. create a new Product
...    Expected result: OK
...    Step 4. Edit this Product 
...    Expected result: OK
...    Step 5.  Create test Bench and use this Product
...    Expected result: OK
...    Step 6.  Delete this Product


*** Test Cases ***
Go To Settings
    Go To Settings Page

Create An Product Entry With Provided Details.
    Select And Click Tab By Name in Setting Page    ${products_tab}
    Create Product Entry Details    ${temp_name}    ${product_dropdown_value}    ${vendor_dropdown_value}     ${domain_dropdown_value}

Edit This Product
    Search And Edit Product    ${temp_name}

Create Project With RDP
    Click Element By Locator    settingsPage    backButton
    Click Element By Locator    homePage    sidebarToggle
    Log To Console    Create new project
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}  
    Log To Console    Create test bench with new product

Create Test Bench And Use This Product
    HomePageFunctions-Search-And-Open-Project    ${pj_name} 
    Click Element By Locator    homePage    sidebarToggle
    Select And Click Tab By Name    ${tb_tab_name}
    Click Create Test Bench Button
    Fill Test Bench Details    ${tb_name}
    ${master_key}    Generate Master Key
    Add Test Bench Element With New Release    ${tb_element_name}    ${temp_name}    ${tb_element_release}    ${tb_element_build}
    Save And Verify Test Bench Created
    Log To Console    Delete the test bench
    Delete Test Bench    ${tb_name}

Delete The Product Entry Based On Name
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${products_tab}
    Search And Delete Product   ${temp_name}
    Verify Product Deleted      ${temp_name}

    Log    Go back to Dashboard to delete the project
    Click Element By Locator    settingsPage    backButton

