param(
    [string]$Url = "https://the-internet.herokuapp.com/login",
    [string]$Username = "tomsmith",
    [string]$Password = "SuperSecretPassword!"
)

function Invoke-SimpleLogin {
    param(
        [string]$Url,
        [string]$Username,
        [string]$Password
    )

    Write-Host "Starting login automation..."
    Write-Host "URL: $Url"

    $scriptDir = $PSScriptRoot
    $libDir    = Join-Path $scriptDir "lib"
    $dllWebDriver = Join-Path $libDir "WebDriver.dll"
    $dllSupport   = Join-Path $libDir "WebDriver.Support.dll"
    if (-not (Test-Path $dllWebDriver)) { throw "WebDriver.dll not found." }
    if (-not (Test-Path $dllSupport))   { throw "WebDriver.Support.dll not found." }
    Unblock-File -Path $dllWebDriver -ErrorAction SilentlyContinue
    Unblock-File -Path $dllSupport   -ErrorAction SilentlyContinue
    Add-Type -Path $dllWebDriver
    Add-Type -Path $dllSupport
    Write-Host "Selenium assemblies loaded."

    # Create ChromeDriver and navigate
    $driver = $null

    try {
        # Create Chrome options
        $chromeOptions = New-Object OpenQA.Selenium.Chrome.ChromeOptions

        # Optional: run headless
        # $chromeOptions.AddArgument("--headless=new")

        # Create ChromeDriver (selenium-manager.exe is used automatically)
        $driver = New-Object OpenQA.Selenium.Chrome.ChromeDriver($chromeOptions)
        $driver.Manage().Window.Maximize()

        Write-Host "Opening the web page..."
        $driver.Navigate().GoToUrl($Url)

        Start-Sleep -Seconds 2
        Write-Host "Page opened successfully." -ForegroundColor Green

    Write-Host "Filling in the login form..."

    # Find fields
    $usernameField = $driver.FindElement([OpenQA.Selenium.By]::Id("username"))
    $passwordField = $driver.FindElement([OpenQA.Selenium.By]::Id("password"))
    $loginButton   = $driver.FindElement([OpenQA.Selenium.By]::CssSelector("button.radius"))

    # Fill them
    $usernameField.Clear()
    $usernameField.SendKeys($Username)

    $passwordField.Clear()
    $passwordField.SendKeys($Password)

    # Click login
    $loginButton.Click()
    Write-Host "Login button clicked."

    Start-Sleep -Seconds 2

    # Check login result
    $bodyText = $driver.FindElement([OpenQA.Selenium.By]::TagName("body")).Text

    if ($bodyText -match "You logged into a secure area!") {
        Write-Host "Login successful!" -ForegroundColor Green
    } else {
        Write-Host "Login might have failed. Check the browser." -ForegroundColor Yellow
    }



    }
    catch {
        Write-Host "Error while opening browser: $($_.Exception.Message)" -ForegroundColor Red
    }
    finally {
        if ($driver -ne $null) {
            Write-Host "Closing browser..."
            $driver.Quit()
        }
    }


}

Invoke-SimpleLogin -Url $Url -Username $Username -Password $Password
