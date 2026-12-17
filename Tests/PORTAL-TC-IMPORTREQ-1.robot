*** Settings ***
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot

Suite Setup           Suite Setup
Suite Teardown        Run Keywords    DELETE PROJECT    ${pj_name}
 ...                   AND    Suite Teardown

Test Tags           testcase-global-import

Documentation    @Author: TMA team
...    Externalid: PORTAL-TC-IMPORTREQ-1
...    Test Objective:
...    Approve test case import request
...    Test Steps:
...    Step 1. login to QA environment, request a project
...    Expected result: OK
...    Step 2. switch to admin and approve
...    Expected result: OK
...    Step 3. Open project, open test case tab, right click menu Import test case from global search
...    Expected result: OK
...    Step 4. Search for the test case of project AT_SEARCH, select test case and click import. send request to import test case
...    Expected result: OK
...    Step 5. switch to another user, open the project AT_SEARCH, select Test case import request tab
...    Expected result: OK
...    Step 6. search the request with Requestor is nta-runner and status is new, approve
...    Expected result: OK
...    Step 7. switch to nta-runner, open test case tab and verify test case is imported
...    Expected result: OK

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
    Check Project Request Approved     ${pj_name}

Import Test Case From Global Search
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Click On Import Test Case from Global Search

Send Import Test Case Request
    Search And Select Test Case To Import From Global Search    AT_search_tc    AT_SEARCH-1
    Send Test Case Import Request   Request from project ${pj_name}    AT_SEARCH-1

Switch To nta-runner-2
    Switch To User    ${username_runner_2}    ${password_runner_2}
    HomePageFunctions-Search-And-Open-Project    AT_SEARCH
    Select And Click Tab By Name        ${testcase_import_request_tab}

Approve Test Case Request
    Approve Test Case Import Request    ${username_runner}    AT_SEARCH-1

Switch To nta-runner
    Switch To User    ${username_runner}    ${password_runner}
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name        ${tc_tab_name}
    Sleep    5s
    Verify Test Case Number Is As Expected    1




