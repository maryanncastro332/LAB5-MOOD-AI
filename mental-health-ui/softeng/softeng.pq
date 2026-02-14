// This file contains your Data Connector logic
[Version = "1.0.0"]
section softeng;

[DataSource.Kind="softeng", Publish="softeng.Publish"]
shared softeng.Contents = (optional message as text) =>
    let
        _message = if (message <> null) then message else "(no message)",
        a = "Hello from softeng: " & _message
    in
        a;

// Data Source Kind description
softeng = [
    Authentication = [
        // Key = [],
        // UsernamePassword = [],
        // Windows = [],
        Anonymous = []
    ]
];

// Data Source UI publishing description
softeng.Publish = [
    Beta = true,
    Category = "Other",
    ButtonText = { Extension.LoadString("ButtonTitle"), Extension.LoadString("ButtonHelp") },
    LearnMoreUrl = "https://powerbi.microsoft.com/",
    SourceImage = softeng.Icons,
    SourceTypeImage = softeng.Icons
];

softeng.Icons = [
    Icon16 = { Extension.Contents("softeng16.png"), Extension.Contents("softeng20.png"), Extension.Contents("softeng24.png"), Extension.Contents("softeng32.png") },
    Icon32 = { Extension.Contents("softeng32.png"), Extension.Contents("softeng40.png"), Extension.Contents("softeng48.png"), Extension.Contents("softeng64.png") }
];
