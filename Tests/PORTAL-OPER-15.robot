*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup         Suite Setup for Admin
Suite Teardown      Suite Teardown

Test Tags           siv    settings    template

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-OPER-15
...    Test Objective: 
...    Report Templates download and delete
...    Test Steps:
...    Step 1 go to settings
...    Expected result: Go to settings
...    Step 2. Go to Global Report Template tab
...    Expected result: Go to Global Report Template tab
...    Step 3. Create a new report template
...    Expected result: The new report template created successfully
...    Step 4. Click the new report templage and download it
...    Expected result: The new report template downloaded successfully
...    Step 5. Click the new report template and delete it 
...    Expected result: The new report template deleted successfully

*** Test Cases ***
Go To Settings
    Go To Settings Page

Create A New Global Report Template
    Select And Click Setting Tab By Name     ${Global_report_template}
    Create New Global Report Template    ${global_report_name}    Type=Test execution    Kind=DOCX

Download The Report Template
    Download Global Report Template    ${global_report_name}
    Select And Click Setting Tab By Name     ${tags_tab}
    Select And Click Setting Tab By Name     ${Global_report_template}

Delete The Report Template
    Delete Global Report Template    ${global_report_name}
