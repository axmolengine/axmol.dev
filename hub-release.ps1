function Get-HubMacInstallerExtension([string]$Version) {
  # Compare the numeric part so prereleases of 0.39.8 also use the new format.
  $coreVersion = [version](($Version -split '[-+]', 2)[0])
  if ($coreVersion -ge [version]'0.39.8') { return '.dmg' }
  return '.pkg'
}
