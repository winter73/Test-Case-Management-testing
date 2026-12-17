*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    DELETE PROJECT    ${pj_name}
...                 AND    Suite Teardown

Metadata            nta_tcid    tcms-19

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-4
...    Test Objective: 
...    Create - Delete Test Case Templates
...    Test Steps:
...    Step 1. login to QA environment as tcms-admin
...    Expected result: OK
...    Step 2. go to settings
...    Expected result: OK
...    Step 3. create test case template using custom fields 
...    Expected result: OK
...    Step 4. create test case using this template 
...    Expected result: OK
...    Step 5.  check that the new fields are added successully to the new test case.
...    Expected result: OK
...    Step 6.  Delete the test case and then the template.
...    Expected result: OK

*** Test Cases ***
Go To Settings
    Set Environment Variable    webdriver.chrome.logfile    ./chromedriver.log
    Set Environment Variable    webdriver.chrome.verboseLogging    true
    Go To Settings Page

Create Test Case Template Using Custom Fields
    Select And Click Tab By Name in Setting Page    ${tc_templates_tab}
    @{custom_fields}    Create List    cfield_input_demo    sample1
    Create New Test Case Template    ${testcase_temp_name}    @{custom_fields}

Create Test Case Using This Template
    Click Element By Locator    settingsPage    backButton
#    Click Element By Locator    homePage    sidebarToggle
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
    HomePageFunctions-Search-And-Open-Project    ${pj_name}    
    Select And Click Tab By Name    ${tc_tab_name}
    Add A Test Case and Attach A File
    ...    ${sats1_title}
    ...    ${tc_summary}
    ...    ${tc_estimatedtime}
    ...    ${tc_estimatedtime_auto}
    ...    ${tc_priority}
    ...    ${tc_complexity}
    ...    ${testcase_temp_name}
    ...    ${tc_mode}
    ...    ${tc_status}
    ...    ${sats1_robot_file}
    Verify Template Used In Test Case    @{custom_field}

Delete The Test Case And The Template
    Delete Test Case    ${sats1_title}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${tc_templates_tab}
    Delete Test Case Template    ${testcase_temp_name}

    Log    Go back to Dashboard to delete the project
    Click Element By Locator    settingsPage    backButton



        










