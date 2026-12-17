*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot 


Suite Setup           Suite Setup for Admin
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-SEARCH-11
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: Login successfully
...    Step 2. Create a new project and copy the test cases from an existing project.
...    Expected result: Import test cases from an existing project
...    Step 3. Check that the TCMS will find many testcases with this phrase
...    Expected result: TCMS will find many testcases with this phrase
...    Step 4. Check the test case on the new project is found
...    Expected result: TCMS will find the test case on the new project 
...    Step 5. Delete this new project
...    Expected result: Check with a new global search that this test case is not found


*** Test Cases ***    

Create New Project 
    Click Create New Project Button
    Create New Project With RDP
    ...    ${pj_prefix}
    ...    ${pj_name}
    ...    ${pj_template}
    ...    ${pj_domain}
    ...    ${pj_summary}
    ...    ${pj_jpc_id}
    ...    ${pj_jpc_name}

Add test case
    ${srcProject}    Set Variable    SATS_Remote
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    Select And Click Tab By Name    ${tc_tab_name}
    Import Test Case From Another Project    ${srcProject}

Search For Testcases With The Phrase 
    Enter Search Term and Verify Results    ${tese_cases_search1}  

Check Testcases With This Phrase
    Verify Test Case Exists Exactly In Results     ${pj_name}-${case_index} - ${tese_cases_search1}

Delete The New Project  
    DELETE PROJECT    ${pj_name}

Check The Testcase Can't Be Searched
    Verify Test Case Not Exists Exactly In Results    ${pj_name}-${case_index} - ${tese_cases_search1}
   