<#
This script iterates over an imported .CSV file of users and outputs:
A CSV file of all users at a particular store
The total amount of users at each store

************** Requirements **************
Must use Import-Csv at least once
Must include at least one loop (for each, or while)
Must include proper code comments
Must define at least 5 variables
Must use either Write-Host or Out-File to display results

Count how many users are active vs inactive
Show how many users are in each store
Calculate the average number of users per store
Find how many users share a specific last name

#>

# --------------------------------------------------------- #
# Select Users Powershell Script
# --------------------------------------------------------- #

# Declare variables
$csvPath = ".\exportUsers_2025-10-8.csv"
$outputPath = ".\allusers.csv"
$userData = @()
$matchedUsers = @()
$groupData
$average
$count = 0
$numOfUsers = 0

# Import CSV and store inside array
$userData = Import-Csv $csvPath

# Loop through each row
foreach ($user in $userData) {
    # Count each row that is read
    $count++
    # Check if the value in "companyName" equals "Cerritos Ford"
    if ($user.companyName -eq "West Covina Honda") {
        $matchedUsers += $user
        $count++
    }
}

# --------------------------------------------------------- #
# Calculate the average number of users per store
# --------------------------------------------------------- #
# Group the data by store name
$groupdedData = $userData | Group-Object -Property companyName

# Calculate totals
foreach ($group in $groupdedData) {
    $companyName = $group.Name
    $userCount = $group.Count
    $totalUsers += $userCount
    $totalCompanies++

    # Check for null values
    if([string]::IsNullOrEmpty($companyName)) {
        $companyName = "Null"
    }

    # Display the total number of users at each company
    Write-Host "$companyName : $userCount"
}

# --------------------------------------------------------- #
# Find how many users share a specific last name
# --------------------------------------------------------- #
foreach ($user in $userData) {
    # Declare variable to hold value for displayName row
    $displayName = $user.displayName

    # Check if displayName ends with desired last name
    # Regular expression \b ensures sets a word boundary and $ ensures Smith is only chosen if it is at the end of the name
    if ($displayName -match "\bSmith$") {
        $numOfUsers++
        Write-Host "$displayName"
    }
}

# Display total amount of users with the same last name
Write-Host "Total number of users with the last name 'Smith': $numOfUsers"
# Calulate the average
$average = $totalUsers / $totalCompanies

# Display the results.
Write-Host "Average: $average"

# --------------------------------------------------------- #
# Export all data to user_data.csv
# --------------------------------------------------------- #
if ($matchedUsers.Count -gt 0) {
    $matchedUsers | Export-Csv $outputPath -NoTypeInformation
}



