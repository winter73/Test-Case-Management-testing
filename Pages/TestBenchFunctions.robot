*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot



*** Keywords ***
# Create New Test Bench
TestBenchFunctions-Press-Create-Button
    ${createTestBenchButton}     GET IDENTIFIERS     createTestBench        createTestBenchButton
    Wait and Click Element    ${createTestBenchButton}
    Sleep    2s
# Enter Test Bench name
TestBenchFunctions-Input-TestBench-Name
    [Arguments]    ${testBenchName}
    ${testBenchNameInput}     GET IDENTIFIERS     createTestBench    testBenchNameInput
    Wait Until Page Contains Element    ${testBenchNameInput}
    Input Text    ${testBenchNameInput}    ${testBenchName}

# Enter Test Bench Notes
# Press Generate Master Key
TestBenchFunctions-Generate-MasterKey
    # Press Generate Key button
    ${status1}=    Run Keyword And Ignore Error    Wait and Click Element    xpath=//button[text()='Generate Master Key']
    # Click the close button in the modal if it appears
    ${status2}=    Run Keyword And Ignore Error    Wait and Click Element    xpath=//div[contains(@class, 'ModalDialog__WrappedComponent')]//button[@data-component-id='nokia-react-components-iconbutton' and @type='button']
# Confirm Create Test Bench
TestBenchFunctions-Confirm-Create-TestBench
    ${addTestBenchButton}     GET IDENTIFIERS     createTestBench    addTestBenchButton
    Wait and Click Element    ${addTestBenchButton}
    Sleep    3s
TestBenchFunctions-Press-TestBench-Options-By-Name
    [Arguments]    ${testBenchName}
    ${optionsButton}=    Set Variable    xpath=//div[@id='testBenchList']//div[@id='${testBenchName}']//button[@id='testBenchBurgerMenu']
    Wait and Click Element    ${optionsButton}
    Sleep    2s
# Press Specific Test Bench Options Button
# Edit Test Bench
TestBenchFunctions-Edit-TestBench
    [Arguments]    ${benchElementName}  ${testBenchName}
    ${optionsButton}=    Set Variable    xpath=//div[@id='testBenchList']//div[@id='${testBenchName}']//button[@id='testBenchBurgerMenu']
    Wait and Click Element    ${optionsButton}
    TestBenchFunctions-Press-TestBench-Options-By-Name    ${benchElementName}
    Wait and Click Element    xpath=//*[@id='testBenchEditButton']
    Sleep    2s


TestBenchFunctions-Press-Add-Bench-Element
    ${addBenchElementButton}     GET IDENTIFIERS     createTestBench    addBenchElementButton
    Wait and Click Element    locator=${addBenchElementButton}
    Sleep    2s

TestBenchFunctions-Create-Bench-Element
    [Arguments]    ${benchElementname}
    TestBenchFunctions-Press-Add-Bench-Element
    ${benchElementNameInput}     GET IDENTIFIERS     createTestBench    benchElementNameInput
    Wait Until Page Contains Element    ${benchElementNameInput}
    Input Text    ${benchElementNameInput}    ${benchElementName}

    ${productDropdown}     GET IDENTIFIERS     createTestBench    productDropdown
    Wait and Click Element    locator=${productDropdown}

    Input Text    xpath=//div[text()='Select the product']/following-sibling::div/input    1830 PSI-L
    Press Keys    xpath=//body    ENTER
    Sleep    2s

    ${releaseDropdown}     GET IDENTIFIERS     createTestBench    releaseDropdown
    Wait and Click Element    locator=${releaseDropdown}
    Sleep    2s

    ${release_1830_PSD_1}     GET IDENTIFIERS     createTestBench    release_1830_PSD_1
    Wait and Click Element    locator=${release_1830_PSD_1}
    Sleep    2s

    TestBenchFunctions-Press-Create-Test-Bench-Element-Button
TestBenchFunctions-Ignore-Key
    ${element_present}=    Run Keyword And Return Status    Element Should Be Visible    xpath=//button[@type='button' and text()='Ignore']
    Run Keyword If    ${element_present}    Click Element    xpath=//button[@type='button' and text()='Ignore']
    Sleep    2s

TestBenchFunctions-Press-Bench-Element-Option
    [Arguments]    ${benchElementName}
    Wait and Click Element    xpath=//button[@id='${benchElementName}-element-optionBtn']
    Sleep    2s
TestBenchFunctions-Press-Edit-Element
    [Arguments]    ${benchElementName}
    TestBenchFunctions-Press-Bench-Element-Option    ${benchElementName}
    Wait and Click Element    xpath=//div[@id='${benchElementName}-element-editBtn']
    Sleep    2s
    TestBenchFunctions-Ignore-Key

TestBenchFunctions-Enter-Bench-Element-Description
    [Arguments]    ${benchElementDescription}
    ${description}     GET IDENTIFIERS     createTestBench    description
    Wait Until Page Contains Element    ${description}
    Input Text    ${description}    ${benchElementDescription}

TestBenchFunctions-Press-Create-Test-Bench-Element-Button
    ${testBenchElementCreateButton}     GET IDENTIFIERS     createTestBench    testBenchElementCreateButton
    Wait and Click Element    locator=${testBenchElementCreateButton}
    Sleep    3s