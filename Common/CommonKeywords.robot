*** Settings ***
Library    SeleniumLibrary
Library    functions.py
Library    OperatingSystem
Library    Collections
Resource    Common.robot

*** Variables ***
${FILE_NAME}        elementIdentifier.yml


*** Keywords ***
Select Tab
    [Arguments]    ${tabLocator}
    ${tabLocater}    GET IDENTIFIERS    settingsPage    ${tabLocator}
    Wait Until Element Is Visible    ${tabLocater}    timeout=10s
    Click Element    ${tabLocater}

Select Dropdown Option
    [Documentation]    Clicks on the dropdown and selects the given option from the list, with fallback handling for multiple scenarios.
    [Arguments]         ${field_identifier}     ${clickDropdown}    ${selectDropdownInput}
    # Ensure dropdown is visible and click it
    ${clickDropdown}     GET IDENTIFIERS      ${field_identifier}        ${clickDropdown}
    ${dropdown_present}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${clickDropdown}    timeout=30s
    Run Keyword If    not ${dropdown_present}    Fail    Dropdown element not found: ${clickDropdown}
    Click Element    ${clickDropdown}

    # Attempt selection with the primary XPath
    # ${primary_present}=    Run Keyword And Return Status    Wait Until Element Is Visible    xpath=(//div[contains(@class, 'MenuItem__DefaultLabel')][normalize-space()='${selectDropdownInput}'])[1]    timeout=10s
    ${primary_present}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible
    ...    xpath=(//div[contains(@class, 'MenuItem__DefaultLabel')][normalize-space()='${selectDropdownInput}'])[1]
    ...    timeout=2s

    FOR    ${i}    IN RANGE    2
        Exit For Loop If    ${primary_present} == True
        Click Element    ${clickDropdown}
        Sleep    1s  # Small delay to allow UI update
        ${primary_present}=    Run Keyword And Return Status
        ...    Wait Until Element Is Visible
        ...    xpath=(//div[contains(@class, 'MenuItem__DefaultLabel')][normalize-space()='${selectDropdownInput}'])[1]
        ...    timeout=2s
    END
    Sleep   2s
    # Run Keyword If    not ${primary_present}    Fail    Element not found after 3 attempts
    Run Keyword If    ${primary_present}    Click Element    xpath=(//div[contains(@class, 'MenuItem__DefaultLabel')][normalize-space()='${selectDropdownInput}'])[1]
    Run Keyword If    ${primary_present}    Log    Selected option using primary XPath: ${selectDropdownInput}

    # Attempt selection with the secondary XPath if the primary fails
    ${secondary_present}=    Run Keyword And Return Status    Wait Until Element Is Visible    xpath=//*[normalize-space(text())='${selectDropdownInput}']    timeout=10s
    FOR    ${i}    IN RANGE    2
        Exit For Loop If    ${secondary_present} == True
        Click Element    ${clickDropdown}
        Sleep    1s  # Small delay to allow UI update
        ${secondary_present}=    Run Keyword And Return Status
        ...    Wait Until Element Is Visible
        ...    xpath=//*[normalize-space(text())='${selectDropdownInput}']
        ...    timeout=2s
    END
    Run Keyword If    not ${primary_present}    Run Keyword If    ${secondary_present}    Click Element   xpath=//*[normalize-space(text())='${selectDropdownInput}']
    Run Keyword If    not ${primary_present} and ${secondary_present}    Log To Console    Selected option using secondary XPath: ${selectDropdownInput}

    # Log failure if neither XPath works
    Run Keyword If    not ${primary_present} and not ${secondary_present}    Fail    Failed to select dropdown option: ${selectDropdownInput}

    Log    Successfully selected dropdown option: ${selectDropdownInput}

Select Checkbox by Name
    [Arguments]    ${checkbox_name}
    Wait Until Page Contains    ${checkbox_name}
    ${checkbox}    Get WebElement    xpath=//div[@data-component-id='nokia-react-components-treelabel'][.//*[contains(., "${checkbox_name}")]]//input[@type='checkbox']
    Wait Until Page Contains Element    ${checkbox}    timeout=10s
    Wait Until Element Is Visible    ${checkbox}    timeout=10
    Wait Until Element Is Enabled    ${checkbox}    timeout=10
    Click Element    ${checkbox}

Select Checkbox by Value
    [Arguments]    ${checkbox_name}
    Wait Until Page Contains    ${checkbox_name}
    ${checkbox}    Get WebElement    xpath=//input[@value='${checkbox_name}']
    Wait Until Page Contains Element    ${checkbox}    timeout=10s
    Wait Until Element Is Visible    ${checkbox}    timeout=10
    Wait Until Element Is Enabled    ${checkbox}    timeout=10
    Click Element    ${checkbox}

Check And Verify Checkbox
    [Documentation]    Locates a checkbox by its label, checks it if not already selected, and verifies it is selected.
    [Arguments]    ${label}

    ${checkbox} =    Get WebElement    xpath=//input[@value='${label}']
    Wait Until Element Is Visible    ${checkbox}    timeout=10
    Wait Until Element Is Enabled    ${checkbox}    timeout=10
    Click Button    ${checkbox}
    
    ${is_checked}=  Run Keyword And Return Status    Get Element Attribute    ${checkbox}    checked
    IF   ${is_checked} != True
        Click Element    ${checkbox}
        ${is_checked}=  Run Keyword And Return Status    Get Element Attribute    ${checkbox}    checked
        Fail    Checkbox with label '${label}' was not checked!    IF    ${is_checked} != True
    ELSE
        Log    Checkbox with label '${label}' is already selected.
    END
    Log    Checkbox with label '${label}' is checked and verified.

Select Multiple Checkboxes
    [Documentation]    Select multiple checkboxes by their names.
    [Arguments]     ${page_identifier}      @{checkboxname}
    
    FOR    ${label}    IN    @{checkboxname}
        Check And Verify Checkbox    ${label}
    END

#Select And Click Tab By Name
#    [Documentation]    Navigate to the tab by its name.
#    [Arguments]    ${tabname}
#
#    ${tabLocater}    Set Variable    xpath=//button[normalize-space(text())='${tabname}']
#    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${tabLocater}    timeout=20s
#    Run Keyword If    '${status}' == 'False'    Fail    Tab with name '${tabname}' was not found.
#
#    Click Element    ${tabLocater}
#
#    Run Keyword And Ignore Error    Wait Until Element Is Not Visible    ${tabLocater}    timeout=5s
#    Log    Successfully navigate to Tab '${tab_name}'.

Select And Click Tab By Name
    [Documentation]    Navigate to the tab by its name.
    [Arguments]    ${tabname}
    #${tabLocater}    Set Variable    xpath=//span[@class='sidebar-text' and normalize-space(.)="${tabname}"]
    ${tabLocater}    Set Variable    xpath=//span[contains(@class, 'sidebar-text') and normalize-space(.)='${tabname}']/ancestor::div[contains(@class,'sidebar-item')]
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${tabLocater}    timeout=20s
    Run Keyword If    '${status}' == 'False'    Fail    Tab with name '${tabname}' was not found.
    Wait Until Element Is Enabled    ${tabLocater}    timeout=20s
    Click Element    ${tabLocater}
    Log    Successfully navigate to Tab '${tab_name}'.

Select And Click Setting Tab By Name
    [Documentation]    Navigate to the tab by its name.
    [Arguments]    ${tabname}
    ${tabLocater}    Set Variable    xpath=//span[contains(@class, 'setting-sidebar-item') and normalize-space(.)="${tabname}"]
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${tabLocater}    timeout=20s
    Run Keyword If    '${status}' == 'False'    Fail    Tab with name '${tabname}' was not found.
    Wait Until Element Is Enabled    ${tabLocater}    timeout=20s
    Click Element    ${tabLocater}
    Log    Successfully navigate to Setting tab '${tab_name}'.

Switch Between Tabs And Verify Load
    [Documentation]    Switches to the browser tab at the specified index and verifies the page load.
    [Arguments]    ${page_identifier}   ${tab_index}    ${wait_for_page_load}=True    ${reportverified}=None
    
    ${handles}=         Get Window Handles
    Run Keyword If      ${tab_index} >= len(${handles})    Fail    Tab index ${tab_index} is out of range.
    ${current_tab}=     Set Variable    ${handles}[0]
    Switch Window       ${handles}[${tab_index}]
    Log To Console      Switched to tab with index ${tab_index}.
    
    Run Keyword If      ${wait_for_page_load}    Wait For Page Load

    ${verify_page}      GET IDENTIFIERS       ${page_identifier}                  ${reportverified}
    Run Keyword If      ${verify_page}        Wait Until Element Is Visible       ${verify_page}      timeout=15
    Log To Console      Successfully switched to tab ${tab_index} and verified page load.

Wait For Page Load
    [Documentation]    Waits until the page is fully loaded after switching tabs.
    Wait Until Element Is Visible    xpath=//body    timeout=15
    Log To Console    Page has finished loading.

Click Create Button
    [Documentation]  Safely clicks the "Create" button on the specified page.  
    [Arguments]         ${page_identifier}      ${createButton}

    # Retrieve the dynamic locator for the "Create" button.
    ${createButtonLocator}=    GET IDENTIFIERS    ${page_identifier}    ${createButton}
    Log    Retrieved locator for "Create" button: ${createButtonLocator}

    # Ensure the button is present on the page.
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${createButtonLocator}    timeout=40s
    Log    Verified the "Create" button is present: ${createButtonLocator}.

    # Verify the button is visible and ready to interact.
    Run Keyword And Continue On Failure    Wait Until Element Is Visible       ${createButtonLocator}    timeout=15s
    Run Keyword And Continue On Failure    Wait Until Element Is Enabled       ${createButtonLocator}    timeout=15s
    
    Click Button    ${createButtonLocator}
    Log    Successfully clicked the "Create" button after ensuring readiness: ${createButtonLocator}.

Clear And Input Text
    [Arguments]     ${field_identifier}
    Wait Until Element Is Visible    ${field_identifier}    timeout=10 seconds
    Wait Until Element Is Enabled    ${field_identifier}    timeout=10 seconds
    ${current_value} =    Get Element Attribute    ${field_identifier}    value
    ${length} =    Get Length    ${current_value}
    ${new_length}=    Evaluate    ${length} + 1
    IF    ${length} == 0
        log    Input value is empty. Skipping input.
        RETURN
    END

    FOR    ${index}    IN RANGE    ${new_length}
        Press Keys    ${field_identifier}    BACKSPACE
    END

Update Field
    [Documentation]    Clears and updates the field with the specified identifier to a new value if it differs from the current value.
    [Arguments]    ${field_identifier}     ${field_locator}     ${new_value}
    
    ${fieldLocator}    GET IDENTIFIERS    ${field_identifier}    ${field_locator}
    Log    Retrieved locator for field: ${fieldLocator}

    Wait Until Element Is Visible    ${fieldLocator}    timeout=15s
    Wait Until Element Is Enabled    ${fieldLocator}    timeout=15s
    Log    Field is now visible: ${fieldLocator}

    ${current_value}    Get Value    ${fieldLocator}
    Log    Current value of field '${fieldLocator}': ${current_value}

    Run Keyword If   '${current_value}' != '${new_value}'    Clear And Input Text    ${fieldLocator}
    Run Keyword If    '${current_value}' != '${new_value}'    Input Text    ${fieldLocator}    ${new_value}
    Run Keyword If    '${current_value}' != '${new_value}'    Log    Updated field '${fieldLocator}' from value '${current_value}' to new value '${new_value}'
    Run Keyword If    '${current_value}' == '${new_value}'    Log    The value for field '${fieldLocator}' is already up-to-date. No changes were made.

# Search Project by Name
#     [Documentation]    Search project by name on my project page.
#     [Arguments]    ${projectName}

#     ${myProjectList}    GET IDENTIFIERS    myProjectsPage    projectList
#     ${searchBar}        GET IDENTIFIERS    myProjectsPage    searchBar
#     Wait Until Page Contains Element    ${myProjectList}    timeout=40s
#     Wait Until Page Contains Element    ${searchBar}

#     Clear Element Text    ${searchBar}
#     Input Text    ${searchBar}    ${projectName}
#     Sleep    2
#     Wait Until Page Contains Element    ${projectName}_card    timeout=10s

Select Dropdown Option By Index
    [Arguments]    ${index}
    ${dropdown_option}    Get WebElement    xpath=//*[@data-component-id="nokia-react-components-dropdown-item${index}"]
    Wait Until Page Contains Element    ${dropdown_option}    timeout=20s
    Wait Until Element Is Visible    ${dropdown_option}    timeout=10s
    Wait Until Element Is Enabled    ${dropdown_option}    timeout=10s
    Click Element    ${dropdown_option} 

HomePageFunctions-Search-For-A-Project
    [Documentation]    Search project by name on my project page.
    [Arguments]    ${projectName}

    ${myProjectList}    GET IDENTIFIERS    myProjectsPage       projectList
    ${searchBar}        GET IDENTIFIERS    myProjectsPage       searchBar
    Wait Until Page Contains Element    ${myProjectList}        timeout=20s
    Wait Until Page Contains Element    ${searchBar}            timeout=20s
    # Update Field    myProjectsPage       searchBar              ${projectName}
    Sleep    1s
    Input Text    ${searchBar}    ${projectName}
    Sleep    1s

HomePageFunctions-Search-And-Open-Project
    [Documentation]    Search and open project by name on my project page.
    [Arguments]    ${projectName}
    HomePageFunctions-Search-For-A-Project    ${projectName}
    ${is_visible}  Run Keyword And Return Status    Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    IF    not ${is_visible}
        Click Element By Locator    myProjectsPage    clearInputSearchBtn
        HomePageFunctions-Search-For-A-Project    ${projectName}
        Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    END
    
    ${row_id} =    Get Element Attribute     //div[@role="row" and .//div[text()="${projectName}"]]    row-index
#    Wait and Click Element     xpath=//div[@row-index="${row_id}"]//button[@id="viewProjectButton"]
    Wait And Click Element    //div[@role="row" and .//div[text()="${projectName}"]]