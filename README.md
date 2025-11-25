# Running

Run with
`pwsh simple-login.ps1`

# Downloading DLLs

You do not create or write the contents of these DLL files.
They are pre-compiled libraries that come from Selenium, not something you code.
Why?
Selenium is written in C# (.NET). When you use Selenium in PowerShell, you’re actually loading the .NET bindings, not writing them.

Go to:
   [https://www.selenium.dev/downloads/](https://www.selenium.dev/downloads/)

Download package:
   **`selenium-dotnet-x.y.z.zip`**

Inside the ZIP:

   ```
   ├── selenium.webdriver.4.38.0.nupkg
   ├── WebDriver.Support.dll
   ```

Rename `selenium.webdriver.4.38.0.nupkg` to `selenium.webdriver.4.38.0.zip`. Inside the zip file, you'll find `WebDriver.dll`.

Copy the `.dll` files into your `lib/` folder.

Inside `selenium.webdriver.4.38.0.zip\runtimes\win\native`, you'll find `selenium-manager.exe`. Also paste it to the `lib/` folder.

### **Important:**

You **never edit** a `.dll` — you only **load** it with:

```powershell
Add-Type -Path "lib/WebDriver.dll"
Add-Type -Path "lib/WebDriver.Support.dll"
```

# PowerShell

PowerShell is dynamically typed.

```ps1
$name = "Alex"
$count = 10
$isValid = $true
```

When do you use [type] in PowerShell? Only if you want to force a specific type, like:
```ps1
[int]$age = "25"      # OK, will convert
[int]$age = "abc"     # ERROR — "abc" cannot convert to int
```
Or when creating .NET types:
```ps1
[System.Text.StringBuilder]$sb = New-Object System.Text.StringBuilder
```

Function parameters can benefit from type annotations. These are optional but helpful.

# HTML

```html
<button class="radius" type="submit">
    <i class="fa fa-2x fa-sign-in"> Login</i>
</button>
```

- **tag**: `button`
- **class**: `radius`
- **type**: `submit`
- **inner HTML contains**: `<i>Login</i>`

A CSS selector `button.radius` means:

* Find an HTML `<button>` element
* That has a CSS class named `radius`

It is equivalent to this in CSS:

```css
button.radius { ... }
```

And in Selenium:

```powershell
$driver.FindElement([OpenQA.Selenium.By]::CssSelector("button.radius"))
```

There are multiple ways to select it.

### ✔️ Using CSS (recommended)

```css
button.radius
```

or:

```css
button[type='submit']
```

or even:

```css
button.fa-sign-in
```

(if the `<i>` tag were inside the button, which it is)

### ✔️ Using XPath

```xpath
//button[@class='radius']
```

Or:

```xpath
//button[contains(., 'Login')]
```

Or:

```xpath
//button[@type='submit']
```

XPath is more powerful but more brittle.

CSS selectors are cleaner.

| Selector type    | When to use                                    |
| ---------------- | ---------------------------------------------- |
| `By.Id`          | Best and safest — if the element has a real ID |
| `By.Name`        | Good for forms                                 |
| `By.CssSelector` | Most flexible, recommended daily use           |
| `By.XPath`       | Powerful, useful when CSS can’t reach easily   |
