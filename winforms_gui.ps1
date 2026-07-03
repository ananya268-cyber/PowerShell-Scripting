#Lab 10: Simple GUI using WinForms

#Load Windows Forms
Add-Type -AssemblyName System.Windows.Forms

#Create form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Simple GUI"
$form.Size = "300,200"

#Create textbox
$textbox = New-Object System.Windows.Forms.TextBox
$textbox.Location = "50,50"
$textbox.Width = 180

# Create button
$button = New-Object System.Windows.Forms.Button
$button.Text = "Show Date"
$button.Location = "100,100"

#BUTTON click event
$button.Add_Click({
    $textbox.Text = Get-Date
})

#Add controls to form
$form.Controls.Add($textbox)
$form.Controls.Add($button)

#showing form
$form.ShowDialog()