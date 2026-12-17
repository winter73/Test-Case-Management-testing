*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/Dashboard.robot
Resource    ../Pages/Settings.robot
Resource    ../Pages/AllProjectPage.robot
Resource    ../Pages/PrivateProjectAccess.robot


Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
...                   AND    Suite Teardown    

Test Tags           siv    PrivatePjAccess

Documentation    @Author: QD E2E team
...    Externalid: PORTAL-PrivatePjAccess-3
...    Test Objective: 
...    Approve Private Project Access Request as project owner
...    Test Steps:
...    Step 1. Requesta customer project with RDP ID 4444 and name _project and prefix _pro
...    Expected result: OK
...    Step 2. Switch to admin user and approve the request
...    Expected result: OK
...    Step 3. Switch to Runner2 and Request Access To Private Project
...    Expected result: OK
...    Step 4. Switch to Runner and Reject Request
...    Expected result: OK
...    Step 5. Switch to nta-runner-2 and check the request record
...    Expected result: OK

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
    Switch To User    ${username_admin}    ${password_admin}
    Approve Project Request    ${pj_name}
    Check Project Request Approved    ${pj_name}

Switch to Runner2 and Request Access To Private Project
    Switch To User    ${username_runner2}    ${password_runner2}
    Select And Click Tab By Name        ${allproject_tab_name}
    Search All Projects And Open Project by Prefix    ${pj_prefix}
    Log to Report    Verify Restricted Access to this Project 
    Wait Until Page Contains    Restricted Access to this Project    timeout=30s
    Click Element By Locator    allProjectsPage    requestPrivatePjAccess
    Input Field    allProjectsPage    reasonForAccessText    I'd like to access please.
    Click Element By Locator    allProjectsPage    requestAccessbtn
    Wait Until Page Contains    The access request was sent successfully.

Switch to Runner and Reject Request
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${Private_access_tab_name}
    Reject Private Project Access Request    New           
    
Switch to nta-runner-2 and check the request record
    Switch To User    ${username_runner2}    ${password_runner2}
    Go To Settings Page
    Select And Click Tab By Name in Setting Page     ${access_requests_tab}
    Verify Private Project Access Request    ${user_email_runner2}    Rejected    ${pj_prefix}

Switch to Runner to delete project
    Switch To User    ${username_runner}    ${password_runner}


