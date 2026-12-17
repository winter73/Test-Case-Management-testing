*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot 


Suite Setup           Suite Setup For Search Page
# Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-SEARCH-10
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: Login successfully
...    Step 2. Search for testcases with the phrase "SIV-SEARCH-TestCase"
...    Expected result: Search function is working
...    Step 3. Check that the TCMS will find many testcases with this phrase
...    Expected result: TCMS will find many testcases with this phrase
...    Step 4. Filter the results with Domains, with value "IP"
...    Expected result: TCMS will find the test case with value IP
...    Step 5. Filter the results with Domains, with value "Optical"
...    Expected result: Change the domain to Optical
...    Step 6. Check with a new search that the testcases can be not found under the Optical domain
...    Expected result: TCMS will find the test case with value optical

*** Test Cases ***    
Search For Testcases With The Phrase 
    Enter Search Term and Verify Results In Search Page    ${tese_cases_search}  

Check Testcases With This Phrase
    Verify Test Case Exists In Results In Search Page    ${tese_cases_search}

Filter The Results With IP Domains    
    Select Filter From Dropdown    Domains    IP
    ${searchBtn}    GET IDENTIFIERS    navigationBar    searchBtn
    Wait Until Element Is Visible    ${searchBtn}
    Click Element By Locator    navigationBar    searchBtn

Check Testcases With This Phrase With IP Domain
    Verify Test Case Exists In Results In Search Page    ${tese_cases_search}

Filter The Results With Optical Domains 
    Unselect Domain Filter From Dropdown      Domains
    Common.LOGIN    ${username_runner3}    ${password_runner3}    custom_url=${url_qa_search_page} 
    Select Filter From Dropdown    Domains    Optical
    ${searchBtn}    GET IDENTIFIERS    navigationBar    searchBtn
    Wait Until Element Is Visible    ${searchBtn}
    Click Element By Locator    navigationBar    searchBtn

Check Testcases With This Phrase With Optical Domain
    Verify Test Case Not Found In Results In Search Page    ${tese_cases_search}
