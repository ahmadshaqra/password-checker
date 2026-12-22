param (
    [Parameter(Mandatory=$true, Position=0)]
    [string]$inputString
)

# hashing input using sha1
$inputBytes = [System.Text.Encoding]::UTF8.GetBytes($inputString)
$hashBytes = [System.Security.Cryptography.SHA1]::Create().ComputeHash($inputBytes)
$inputHash = [BitConverter]::ToString($hashBytes) -replace '-', ''

# partitioning hash
$hashPrefix = $inputHash.Substring(0,5)
$hashSuffix = $inputHash.Substring(5)

# querying api
$apiUrl = "https://api.pwnedpasswords.com/range/$hashPrefix"
try {
    $apiResponse = Invoke-RestMethod -Uri $apiUrl -Method Get
} catch {
    Write-Host "Error retrieving data from API: $_"
    exit
}

# search api response
$foundMatch = $apiResponse -split "`n" | Where-Object { $_ -like ($hashSuffix + ":*") }
if (-not $foundMatch) {
    Write-Host "This password has not been seen in any data breaches!"
} else {
    [int]$countInt = [int]$foundMatch.Split(":")[1]
    $countString = $countInt.ToString("N0")
    Write-Host "This password has been seen $countString times before in data breaches!"
}
