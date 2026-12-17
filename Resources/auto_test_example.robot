*** Variables ***
${test_var_1}    Hello, Robot Framework!
${expected_var_1}    Hello, Robot Framework!
${expected_var_2}    Hello, Robot Framework!!

*** Test Cases ***
Compare 2 Similar Text (True)
    [Documentation]    Compare 2 similar text
    Should be equal  ${test_var_1}   ${expected_var_1}

Compare 2 Different Text (False)
    [Documentation]    Compare 2 different text
    Should be equal  ${test_var_1}   ${expected_var_1}

Compare 2 Different Text (True)
    [Documentation]    Compare 2 different text
    Should not be equal  ${test_var_1}   ${expected_var_2}
    Sleep  5s


