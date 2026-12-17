*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/AllProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown

Metadata            nta_tcid    tcms-26

Test Tags           siv

Documentation    @Author: QD E2E team
...    Externalid: SIV-PROJ-9
...    Test Objective: 
...    all project for private project
...    Test Steps:
...    Step 1. Request a customer project with RDP ID 4444 and name _project and prefix _pro, update tag=alarms
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Login with nta-runner. go all project tab, filter and click project=ACEA-AA
...    Expected result: OK
...    Step 4. check warning message.
...    Expected result: OK
...    Step 5. filter and click project=SATS_Remote_ATC, go to test case tab. click first test case for detail.
...    Expected result: OK
...    Step 6. filter with tags=alarms, then filter=_projectxxx, click project=_projectxxx
...    Expected result: OK
...    Step 7. import test case from other project=SATS_Remote_ATC
...    Expected result: OK

*** Test Cases ***
Request A Project and update tags=alarms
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
    ...    alarms

Switch To Admin And Approve The Request
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved     ${pj_name}

Switch To nta-runner And Open Project ACEA For Verification
    Switch To User    ${username_runner}    ${password_runner}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ACEA-A
    Log to Report    Verify Restricted Access to this Project ACEA-A 
    Wait Until Page Contains    Restricted Access to this Project    timeout=30s
    Click Element By Locator    allProjectsPage    allProjectsAlertWarnBtn
    Click Element By Locator    allProjectsPage    unSelectProject   

Switch To Project BWI-BB And Verify
    Switch To User    ${username_runner}    ${password_runner}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    SATS_Remote_ATC
    Select And Click Tab By Name    ${tc_tab_name}
    Click Element By Locator    createTestCase    testCase1
    ${editTestCase}    GET IDENTIFIERS    createTestCase    editTestCase
    Wait Until Element Is Visible    ${editTestCase}    timeout=30s
    Wait Until Page Contains    Summary    timeout=10s

Filter And Open Created Project
    Select And Click Tab By Name    ${allproject_tab_name}
    Wait For Page Load
    Search All Projects And Open Project by TagsAndName    projectName=${pj_name}    tags=alarms
    Wait Until Page Contains    Project summary    timeout=30s

Import Test Case From Other Project
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    SATS_Remote_ATC
    Log To Report    Test cases are successfully imported















    


    
    







