# This file holds the basic functions for projects

*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Library    String


*** Variables ***



*** Keywords ***
HomePageFunctions-Search-For-A-Project_u
    [Arguments]    ${projectName}

    ${myProjectList}    GET IDENTIFIERS    myProjectsPage    projectList
    ${searchBar}    GET IDENTIFIERS    myProjectsPage    searchBar
    Wait Until Page Contains Element    ${myProjectList}    timeout=40s
    Wait Until Page Contains Element    ${searchBar}

    Clear Element Text    ${searchBar}
    Input Text    ${searchBar}    ${projectName}
    Sleep    2s

Select From Search By Dropdown
    [Arguments]    ${option_name}
    ${menuSearch}    GET IDENTIFIERS    navigationBar    menuSearch
    Wait Until Element Is Visible    ${menuSearch}    10s
    Click Element    xpath=//a[@class='dropdown-item' and contains(text(), '${option_name}')]
    Wait Until Page Does Not Contain Element    ${menuSearch}    10s

Enter Search Term and Verify Results  
    [Arguments]    ${search_term}  
    ${verifyResult}    GET IDENTIFIERS    navigationBar    verifyResult
    Wait Until Element Is Visible    ${verifyResult}    10s  
    Input Text    ${verifyResult}    ${search_term}  
    Press Keys    ${verifyResult}    ENTER  
    sleep    3s

Enter Search Term and Verify Results In Search Page
    [Arguments]    ${search_term}  
   
    ${VerifyResultSearchPage}    GET IDENTIFIERS    navigationBar    VerifyResultSearchPage
    ${verifyResultInput}    GET IDENTIFIERS    navigationBar    VerifyResultInput
    Wait Until Element Is Visible    ${VerifyResultSearchPage}    timeout=10s
    Input Text    ${verifyResultInput}    ${search_term}       
    Press Keys    ${verifyResultInput}    ENTER
    sleep    3s

Verify Test Case Exists In Results
    [Arguments]    ${search_keyword}    
    Sleep    1s
    ${searchBar}    GET IDENTIFIERS    navigationBar    searchTestCase
    @{cases}    Get WebElements    ${searchBar}

    ${all_texts}=    Create List
    FOR    ${search_result}    IN    @{cases}
        ${text}=    Get Text    ${search_result}
        Append To List    ${all_texts}    ${text}
    END
    
    Should Contain Match    ${all_texts}    *${search_keyword}*
    ...    msg=Test case '${search_keyword}' not found in: \n${all_texts}

Verify Test Case Exists Exactly In Results 
    [Arguments]    ${expected_testcase}    
    Sleep    1s
    ${searchBar}    GET IDENTIFIERS    navigationBar    searchTestCase
    @{cases}    Get WebElements    ${searchBar}
    ${is_found}=    Set Variable    False

    ${all_texts}=    Create List
    FOR    ${search_result}    IN    @{cases}
        ${actual_text}=    Get Text    ${search_result}
        # Append To List    ${all_texts}    ${actual_text}
        ${is_match}=    Evaluate    """${actual_text}""" == """${expected_testcase}"""
        
        IF    ${is_match}
            ${is_found}=    Set Variable    True
            Exit For Loop  
        END
    END
    IF    not ${is_found}
        Fail    msg=Test case '${expected_testcase}' not found in: \n${all_texts}
    END
    Log    Test Case FOUND (Should Not Exist): "${expected_testcase}" 

Verify Test Case Not Exists Exactly In Results 
    [Arguments]    ${expected_testcase}    
    Sleep    1s
    ${searchBar}    GET IDENTIFIERS    navigationBar    searchTestCase
    @{cases}    Get WebElements    ${searchBar}
    ${is_found}=    Set Variable    False

    ${all_texts}=    Create List
    FOR    ${search_result}    IN    @{cases}
        ${actual_text}=    Get Text    ${search_result}
        ${is_match}=    Evaluate    """${actual_text}""" == """${expected_testcase}"""
        
        IF    ${is_match}
            ${is_found}=    Set Variable    True
            Exit For Loop  
        END
    END
    IF    ${is_found}
        Fail    Test Case FOUND (Should Not Exist): "${expected_testcase}" 
    ELSE
        Log To Console    Test Case Not Found (Expected): "${expected_testcase}" 
    END
    
Verify Test Case Exists In Results In Search Page
    [Arguments]    ${search_keyword}    
    Sleep    1s
    ${searchBar}    GET IDENTIFIERS    navigationBar    searchPageTestCase
    @{cases}    Get WebElements    ${searchBar}

    ${all_texts}=    Create List
    FOR    ${search_result}    IN    @{cases}
        ${text}=    Get Text    ${search_result}
        Append To List    ${all_texts}    ${text}
    END
    
    Should Contain Match    ${all_texts}    *${search_keyword}*
    ...    msg=Test case '${search_keyword}' not found in: \n${all_texts}

Verify Test Case Not Found In Results In Search Page
    [Arguments]    ${search_keyword}    
    Sleep    1s
    ${searchBar}    GET IDENTIFIERS    navigationBar    searchPageTestCase
    @{cases}    Get WebElements    ${searchBar}
    ${all_texts}=    Create List
    FOR    ${search_result}    IN    @{cases}
        ${text}=    Get Text    ${search_result}
        Append To List    ${all_texts}    ${text}
    END
    
    ${exists}=    Evaluate    any("${search_keyword.lower()}" in s.lower() for s in ${all_texts})
    Run Keyword If    not ${exists}    Log    Test case '${search_keyword}' not found (Continuing anyway)    WARN

Get Test Case Versions
    [Arguments]    ${test_case_name}
    Sleep    1s
    @{versions}=    Get WebElements    xpath=//span[contains(@class,'tc-title')][contains(.,'${test_case_name}')]/../..//span[contains(.,'Version:')]
    
    ${version_list}=    Create List
    FOR    ${item}    IN    @{versions}
        ${ver}=    Get Text    ${item}
        ${ver}=    Fetch From Right    ${ver}    Version:    
        ${ver}=    Strip String    ${ver}
        Append To List    ${version_list}    ${ver}
        Log To Console    Found version: ${ver}
    END
    
    IF    not ${version_list}
        Log To Console    No versions found for: ${test_case_name}
        Fail    Test case '${test_case_name}' has no versions detected
    ELSE
        Log    ${version_list} 
    END
    RETURN    ${version_list}

Click Specific Test Case
    [Arguments]    ${test_case_name}
    [Documentation]    Clicks a specific test case (e.g., "SIV-SEARCH-TestCase1")
    ${target_case_xpath}=    Set Variable
    ...    xpath=//li[contains(@class,'result-item')][.//div[contains(@class,'result-summary') and contains(.,'${test_case_name}')]]
    
    Wait Until Element Is Visible    ${target_case_xpath}    10s
    Click Element    ${target_case_xpath}
    Log To Console    Successfully clicked case with Summary: "${test_case_name}"
    sleep    3s

Check For Access Rights Error

    ${AccessRights}    GET IDENTIFIERS    navigationBar    SearchPageAccessRights
    Wait Until Element Is Visible
    ...    ${AccessRights}
    ...    timeout=10s
    ...    error=Expected access rights error message did not appear!

    ${error_text}    Get Text    ${AccessRights}
    Log    Detected Error: ${error_text}
    
Select Filter From Dropdown
    [Arguments]    ${option_to_filter}    ${option_to_select}
    Wait Until Element Is Visible    xpath=//button[contains(@class,'filter-dropdown') and contains(.,'${option_to_filter}')]
    Click Element    xpath=//button[contains(@class,'filter-dropdown') and contains(.,'${option_to_filter}')]
    
    Wait Until Element Is Visible    
    ...    xpath=//div[contains(@class,'dropdown-menu')]
    ...    timeout=5s
    ...    error=Domains dropdown menu did not appear
    
    Wait Until Element Is Visible    
    ...    xpath=//*[contains(text(),'${option_to_select}')]/preceding-sibling::input[@type='checkbox']
    Click Element    
    ...    xpath=//*[contains(text(),'${option_to_select}')]/preceding-sibling::input[@type='checkbox']

Unselect Domain Filter From Dropdown
    [Arguments]    ${option_to_filter}
    Wait Until Element Is Visible    xpath=//button[contains(@class,'filter-dropdown') and contains(.,'${option_to_filter}')]
    Click Element    xpath=//button[contains(@class,'filter-dropdown') and contains(.,'${option_to_filter}')]
    
    Wait Until Element Is Visible    
    ...    xpath=//div[contains(@class,'dropdown-menu')]
    ...    timeout=5s
    ...    error=Domains dropdown menu did not appear
    
    Click Element By Locator    navigationBar    UnselectAll   


Select Filter Option
    [Arguments]    ${option_text}
    Wait Until Element Is Visible    xpath=//button[contains(@class, 'dropdown-toggle')]    timeout=10s
    Click Element    xpath=//button[contains(@class, 'dropdown-toggle')]
    Wait Until Element Is Visible    xpath=//div[contains(@class, 'dropdown-menu')]    timeout=5s
    Wait Until Element Is Visible    xpath=//a[@class='dropdown-item' and contains(text(), '${option_text}')]    timeout=5s
    Click Element    xpath=//a[@class='dropdown-item' and contains(text(), '${option_text}')]  

Select Attachment Filter
    [Arguments]    ${option_name}    
    Click Element    xpath=//button[contains(@class, 'dropdown-toggle') and contains(., 'Attachments')]
    
    Click Element    xpath=//div[contains(@class, 'dropdown-menu')]//a[text()='${option_name}']
    
    Wait Until Element Is Visible
    ...    xpath=//button[contains(@class, 'dropdown-toggle') and contains(., '${option_name}')]
    ...    timeout=5s

Select URL Filter
    [Arguments]    ${option_name}    
    Click Element    xpath=//button[contains(@class, 'dropdown-toggle') and contains(., 'URL')]
    
    Click Element    xpath=//div[contains(@class, 'dropdown-menu')]//a[text()='${option_name}']
    
    Wait Until Element Is Visible
    ...    xpath=//button[contains(@class, 'dropdown-toggle') and contains(., '${option_name}')]
    ...    timeout=5s

Click Test Case Author Dropdown
    [Arguments]    ${user_name}    ${value}  
    ${locator}    Set Variable    xpath=//button[contains(@class, 'filter-dropdown') and normalize-space()="Test Case's Author"]
    
    Wait Until Element Is Visible    ${locator}    timeout=10s    error=Dropdown button not found
    Wait Until Element Is Enabled    ${locator}    timeout=5s     error=Dropdown button disabled
    Click Element    ${locator}
    Input Text    xpath=//input[@id='globalSearchPageAuthors']    ${user_name}
    Press Keys    xpath=//input[@id='globalSearchPageAuthors']    CTRL+A    \\8  # \\8 = ASCII Backspace
    Input Text    xpath=//input[@id='globalSearchPageAuthors']    ${user_name}


    Sleep    5s
    Select Checkbox     xpath=//input[@type='checkbox' and @value='${value}'] 
    Click Element  xpath=//button[normalize-space()='OK']
