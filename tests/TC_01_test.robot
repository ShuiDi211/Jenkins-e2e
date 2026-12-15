*** Test Cases ***
Test001
    [Documentation]    This test case demonstrates how to get the current date in a specific format.
    ${TODAY}=    Get Time    format=%Y%m%d
    Log    Today's date is: ${TODAY}

    