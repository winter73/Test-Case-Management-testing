*** Settings ***
Resource            ../Common/Common.robot
Resource            ../Common/CleanUp.robot
Resource            ../Pages/CreateProjectPage.robot
Resource            ../Pages/CreateTestBench.robot
Resource            ../Pages/CreateTestPlan.robot
Resource            ../Pages/CreateTestSession.robot
Resource            ../Pages/TestExecutions.robot
Resource            ../Pages/Settings.robot

Suite Setup         Suite Setup for Admin
Suite Teardown      Run Keywords    Suite Teardown

Metadata            nta_tcid    tcms-21

Test Tags           siv

Documentation       @Author: QD E2E team
...                 Externalid:  SIV-PROJ-ROLES-13
...                 Test Objective:
...                 Superuser dont not have access to vender/product in setting page
...                 Test Steps:
...                 Step 1. Login to QA environment with admin credentials. Grant superuser Role to nta-runner-2
...                 Expected result: Login in successfully
...                 Step 2. Go to setting page, verify superuser dont not have access to create product in setting page
...                 Expected result: Superuser dont not have access to create product in setting page


*** Test Cases ***
Grant superuser Role
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Search And Grant User Role    ${user_email_runner2}    ${setting_supperuser_role}

Verify Superuser NOT Allowed To Create Product
    Switch To User    ${username_runner2}    ${password_runner2}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${products_tab}
    ${createProductBtn}    GET IDENTIFIERS    settingsPage    createProductBtn
    Element Should Not Be Visible  
    ...    ${createProductBtn}
    ...    "Create Product" button is visible however it shouldn't be!

Verify Superuser NOT Allowed To Create Templates
    Select And Click Tab By Name in Setting Page      ${templates_tab}
    ${createProjectTemplateBtn}    GET IDENTIFIERS    settingsPage    createProjectTemplateBtn
    Element Should Not Be Visible 
    ...    ${createProjectTemplateBtn}    
    ...    "Create Project Template" button is visible however it shouldn't be!

    Select And Click Tab By Name in Setting Page    ${tp_templates_tab}
    ${createTestPlanTemplateBtn}    GET IDENTIFIERS    settingsPage    createTestPlanTemplateBtn
    Element Should Not Be Visible  
    ...    ${createTestPlanTemplateBtn}  
    ...    "Create Project Template" button is visible however it shouldn't be!

    Select And Click Tab By Name in Setting Page    ${tp_templates_tab}
    ${createTestCaseTemplateBtn}    GET IDENTIFIERS    settingsPage    createTestCaseTemplateBtn
    Element Should Not Be Visible  
    ...    ${createTestCaseTemplateBtn}  
    ...    "Create Case Template" button is visible however it shouldn't be!

Verify Superuser NOT Allowed To Create Vendors
    Select And Click Tab By Name in Setting Page     ${vendors_tab}
    ${createVendorBtn}    GET IDENTIFIERS    settingsPage    createVendorBtn
    Wait Until Element Is Not Visible  
    ...    ${createVendorBtn}  
    ...    timeout=5s  
    ...    error="Create a vendor" button is visible however it shouldn't be!

Grant User Role Back To User
    Switch To User    ${username_runner3}    ${password_runner3}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${users_management_tab}
    Search And Grant User Role    ${user_email_runner2}    ${setting_user_role}