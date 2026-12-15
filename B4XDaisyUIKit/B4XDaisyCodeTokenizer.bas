B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
' Stateful, line-oriented tokenizer for B4XDaisyCodeView.
' Produces List<Map> tokens. Each token contains Text and Kind.
#IgnoreWarnings:12,9

Sub Class_Globals
    Private mBlockComment As Boolean
    Private mTemplateString As Boolean
    Private mSmartString As Boolean
    Private mTripleQuote As String
    Private mHtmlComment As Boolean
    Private mKnownTypes As Map
End Sub

Public Sub Initialize
    Reset
End Sub

Public Sub Reset
    mBlockComment = False
    mTemplateString = False
    mSmartString = False
    mTripleQuote = ""
    mHtmlComment = False
    mKnownTypes.Initialize
End Sub

Public Sub Tokenize(Source As String, Language As String) As List
    Reset
    Dim output As List
    output.Initialize
    Dim normalized As String = Source.Replace(CRLF, Chr(10)).Replace(CR, Chr(10))
    Dim lines() As String = Regex.Split(Chr(10), normalized)
    For Each line As String In lines
        output.Add(TokenizeLine(line, Language))
    Next
    Return output
End Sub

Private Sub TokenizeLine(Line As String, Language As String) As List
    Dim result As List
    result.Initialize
    Dim lang As String = Language.ToLowerCase
    Dim i As Int = 0
    Do While i < Line.Length
        Dim start As Int = i
        Dim ch As String = Line.SubString2(i, i + 1)
        Dim kind As String = "plain"
        Dim value As String = ""

        If mHtmlComment Then
            Dim htmlEnd As Int = Line.IndexOf2("-->", i)
            If htmlEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, htmlEnd + 3)
                i = htmlEnd + 3
                mHtmlComment = False
            End If
            kind = "comment"
        Else If mBlockComment Then
            Dim closeAt As Int = Line.IndexOf2("*/", i)
            If closeAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, closeAt + 2)
                i = closeAt + 2
                mBlockComment = False
            End If
            kind = "comment"
        Else If mSmartString Then
            Dim smartEnd As Int = Line.IndexOf2(Chr(34) & "$", i)
            If smartEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, smartEnd + 2)
                i = smartEnd + 2
                mSmartString = False
            End If
            kind = "string"
        Else If mTemplateString Then
            Dim closeTemplate As Int = Line.IndexOf2("`", i)
            If closeTemplate = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, closeTemplate + 1)
                i = closeTemplate + 1
                mTemplateString = False
            End If
            kind = "string"
        Else If mTripleQuote <> "" Then
            Dim tripleAt As Int = Line.IndexOf2(mTripleQuote, i)
            If tripleAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, tripleAt + 3)
                i = tripleAt + 3
                mTripleQuote = ""
            End If
            kind = "string"
        Else If IsB4XLanguage(lang) And ch = "#" And IsB4XDirectiveStart(Line, i) Then
            value = Line.SubString(i)
            i = Line.Length
            kind = "keyword"
        Else If IsLineCommentStart(Line, i, lang) Then
            value = Line.SubString(i)
            i = Line.Length
            kind = "comment"
        Else If (lang = "html" Or lang = "xml" Or lang = "svg") And i + 4 <= Line.Length And Line.SubString2(i, i + 4) = "<!--" Then
            Dim htmlEnd As Int = Line.IndexOf2("-->", i + 4)
            If htmlEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mHtmlComment = True
            Else
                value = Line.SubString2(i, htmlEnd + 3)
                i = htmlEnd + 3
            End If
            kind = "comment"
        Else If IsBlockCommentLanguage(lang) And ch = "/" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "/*" Then
            Dim endAt As Int = Line.IndexOf2("*/", i + 2)
            If endAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mBlockComment = True
            Else
                value = Line.SubString2(i, endAt + 2)
                i = endAt + 2
            End If
            kind = "comment"
        Else If (lang = "python" Or lang = "py") And (Line.SubString(i).StartsWith("'''") Or Line.SubString(i).StartsWith(Chr(34) & Chr(34) & Chr(34))) Then
            mTripleQuote = Line.SubString2(i, i + 3)
            Dim tripleEnd As Int = Line.IndexOf2(mTripleQuote, i + 3)
            If tripleEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, tripleEnd + 3)
                i = tripleEnd + 3
                mTripleQuote = ""
            End If
            kind = "string"
        Else If IsB4XLanguage(lang) And ch = "$" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "$" & Chr(34) Then
            Dim smartEnd As Int = Line.IndexOf2(Chr(34) & "$", i + 2)
            If smartEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mSmartString = True
            Else
                value = Line.SubString2(i, smartEnd + 2)
                i = smartEnd + 2
            End If
            kind = "string"
        Else If ch = "'" Or ch = Chr(34) Or (ch = "`" And (lang = "javascript" Or lang = "js" Or lang = "typescript" Or lang = "ts")) Then
            Dim quote As String = ch
            i = i + 1
            Dim escaped As Boolean = False
            Do While i < Line.Length
                Dim qch As String = Line.SubString2(i, i + 1)
                i = i + 1
                If escaped Then
                    escaped = False
                Else If qch = "\" Then
                    escaped = True
                Else If qch = quote Then
                    If IsB4XLanguage(lang) And quote = Chr(34) And i < Line.Length And Line.SubString2(i, i + 1) = quote Then
                        i = i + 1
                    Else
                        Exit
                    End If
                End If
            Loop
            value = Line.SubString2(start, i)
            kind = "string"
            If quote = "`" And i = Line.Length And (Line.Length = 0 Or Line.SubString2(i - 1, i) <> "`") Then mTemplateString = True
        Else If IsNumberStart(Line, i) Then
            i = ReadNumberEnd(Line, i, lang)
            value = Line.SubString2(start, i)
            kind = "number"
        Else If IsIdentifierStart(ch) Then
            i = i + 1
            Do While i < Line.Length
                If IsIdentifierPart(Line.SubString2(i, i + 1)) = False Then Exit
                i = i + 1
            Loop
            value = Line.SubString2(start, i)
            kind = ClassifyWord(value, Line, start, i, lang)
        Else
            Dim op As String = GetOperatorAt(Line, i)
            If op <> "" Then
                value = op
                i = i + op.Length
                kind = "operator"
            Else
                value = ch
                i = i + 1
                If ch = Chr(9) Then value = "    "
                If "()[]{}.,:;".Contains(ch) Then kind = "punctuation"
            End If
        End If

        AddToken(result, value, kind)
    Loop
    Return result
End Sub

Private Sub IsB4XDirectiveStart(Line As String, Position As Int) As Boolean
    If Position = 0 Then Return True
    Dim p As Int
    Dim ch As String
    For p = 0 To Position - 1
        ch = Line.SubString2(p, p + 1)
        If ch <> " " And ch <> Chr(9) Then Return False
    Next
    Return True
End Sub

Private Sub IsLineCommentStart(Line As String, Position As Int, Language As String) As Boolean
    Dim rest As String = Line.SubString(Position)
    If IsB4XLanguage(Language) And rest.StartsWith("'") Then Return True
    If (Language = "python" Or Language = "py" Or Language = "bash" Or Language = "sh" Or Language = "ruby" Or Language = "yaml" Or Language = "yml" Or Language = "r") And rest.StartsWith("#") Then Return True
    If (Language = "sql" Or Language = "lua" Or Language = "haskell") And rest.StartsWith("--") Then Return True
    If (Language = "javascript" Or Language = "js" Or Language = "typescript" Or Language = "ts" Or Language = "java" Or Language = "kotlin" Or Language = "kt" Or Language = "c" Or Language = "cpp" Or Language = "csharp" Or Language = "cs" Or Language = "go" Or Language = "rust" Or Language = "swift" Or Language = "dart" Or Language = "php") And rest.StartsWith("//") Then Return True
    If Language = "php" And rest.StartsWith("#") Then Return True
    Return False
End Sub

Private Sub IsB4XLanguage(Language As String) As Boolean
    Select Case Language.ToLowerCase
        Case "b4x", "b4a", "b4i", "b4j", "b4r", "basic", "vb", "vba"
            Return True
    End Select
    Return False
End Sub

Private Sub IsBlockCommentLanguage(Language As String) As Boolean
    Select Case Language.ToLowerCase
        Case "javascript", "js", "typescript", "ts", "java", "kotlin", "kt", "c", "cpp", "csharp", "cs", "go", "rust", "swift", "dart", "php", "css", "sql"
            Return True
    End Select
    Return False
End Sub

Private Sub ClassifyWord(Value As String, Line As String, StartIndex As Int, NextIndex As Int, Language As String) As String
    Dim lower As String = Value.ToLowerCase
    If IsB4XLanguage(Language) Then
        If IsB4XOperatorWord(lower) Then Return "operator"
        If IsB4XKeyword(lower) Then Return "keyword"
        If IsB4XType(lower) Then Return "type"
        Dim previous As String = GetPreviousWord(Line, StartIndex).ToLowerCase
        If previous = "type" Then
            ' Type declarations introduce a file-local name that can be reused later.
            mKnownTypes.Put(lower, True)
            Return "type"
        End If
        If previous = "as" Or previous = "new" Then Return "type"
        If mKnownTypes.ContainsKey(lower) Then Return "type"
        If IsB4XConstant(lower) Then Return "constant"
    Else
        If IsKeyword(lower, Language) Then Return "keyword"
        If IsConstant(lower) Then Return "constant"
    End If

    Dim p As Int = NextIndex
    Do While p < Line.Length And (Line.SubString2(p, p + 1) = " " Or Line.SubString2(p, p + 1) = Chr(9))
        p = p + 1
    Loop
    If p < Line.Length And Line.SubString2(p, p + 1) = "(" Then Return "function"
    If IsB4XLanguage(Language) = False And Value.Length > 0 And Value.SubString2(0, 1) >= "A" And Value.SubString2(0, 1) <= "Z" Then Return "type"
    Return "plain"
End Sub

Private Sub GetPreviousWord(Line As String, StartIndex As Int) As String
    Dim p As Int = StartIndex - 1
    Dim ch As String
    Do While p >= 0
        ch = Line.SubString2(p, p + 1)
        If ch <> " " And ch <> Chr(9) Then Exit
        p = p - 1
    Loop
    Dim finish As Int = p + 1
    Do While p >= 0
        ch = Line.SubString2(p, p + 1)
        If IsIdentifierPart(ch) = False Then Exit
        p = p - 1
    Loop
    Return Line.SubString2(p + 1, finish)
End Sub

Private Sub IsB4XKeyword(Value As String) As Boolean
    Dim words As String = " array as catch continue dim do each else elseif end exit for if in loop next private public raiseevent return select sleep step sub then to try type until wait while "
    Return words.Contains(" " & Value & " ")
End Sub

Private Sub IsB4XOperatorWord(Value As String) As Boolean
    Return Value = "and" Or Value = "or" Or Value = "xor" Or Value = "not" Or Value = "mod" Or Value = "is"
End Sub

Private Sub IsB4XType(Value As String) As Boolean
    Dim words As String = " boolean byte char double float int long object short string list map uint ulong "
    Return words.Contains(" " & Value & " ")
End Sub

Private Sub IsKeyword(Value As String, Language As String) As Boolean
    Dim common As String = " if else for while do switch case break continue return throw try catch finally new class extends implements interface enum import package public private protected static final void null true false this super const let var function async await yield typeof instanceof in of export default from as get set lambda fun val object companion override suspend data sealed when lateinit internal abstract open inline reified operator infix where vararg delegate by init constructor throws transient volatile synchronized native assert namespace using virtual ref out params readonly dynamic echo print include require trait use foreach endforeach endif endfor endwhile endclass endfunction "
    Dim python As String = " def class return if elif else for while break continue pass lambda yield with as import from try except finally raise global nonlocal and or not is in async await self none true false "
    Dim sql As String = " select from where join inner left right outer on as insert into values update set delete create alter drop table index primary key foreign references null not and or like between group by order having limit offset distinct count sum avg min max case when then else end union all exists "
    Dim json As String = " true false null "
    Select Case Language
        Case "python", "py"
            Return python.Contains(" " & Value & " ")
        Case "sql"
            Return sql.Contains(" " & Value & " ")
        Case "json"
            Return json.Contains(" " & Value & " ")
        Case "xml", "html", "css", "yaml", "yml"
            Return False
        Case Else
            Return common.Contains(" " & Value & " ")
    End Select
End Sub

Private Sub IsB4XConstant(Value As String) As Boolean
    Return Value = "true" Or Value = "false" Or Value = "null" Or Value = "me" Or Value = "ce" Or Value = "cpi" Or Value = "crlf" Or Value = "quote" Or Value = "tab"
End Sub

Private Sub IsConstant(Value As String) As Boolean
    Return Value = "true" Or Value = "false" Or Value = "null" Or Value = "undefined" Or Value = "none"
End Sub

Private Sub IsNumberStart(Line As String, Position As Int) As Boolean
    Dim ch As String = Line.SubString2(Position, Position + 1)
    If IsDigit(ch) Then Return True
    If ch = "." And Position + 1 < Line.Length Then
        Return IsDigit(Line.SubString2(Position + 1, Position + 2))
    End If
    Return False
End Sub

Private Sub ReadNumberEnd(Line As String, StartIndex As Int, Language As String) As Int
    Dim i As Int = StartIndex
    If i + 1 < Line.Length And Line.SubString2(i, i + 2).ToLowerCase = "0x" Then
        i = i + 2
        Do While i < Line.Length And IsHexDigit(Line.SubString2(i, i + 1))
            i = i + 1
        Loop
        Return i
    End If

    If Line.SubString2(i, i + 1) = "." Then i = i + 1
    Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
        i = i + 1
    Loop
    If i < Line.Length And Line.SubString2(i, i + 1) = "." Then
        If i + 1 < Line.Length And IsDigit(Line.SubString2(i + 1, i + 2)) Then
            i = i + 1
            Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
                i = i + 1
            Loop
        End If
    End If
    If i < Line.Length And (Line.SubString2(i, i + 1) = "e" Or Line.SubString2(i, i + 1) = "E") Then
        Dim exponentStart As Int = i
        i = i + 1
        If i < Line.Length And (Line.SubString2(i, i + 1) = "+" Or Line.SubString2(i, i + 1) = "-") Then i = i + 1
        Dim digitStart As Int = i
        Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
            i = i + 1
        Loop
        If i = digitStart Then i = exponentStart
    End If
    Return i
End Sub

Private Sub IsHexDigit(Value As String) As Boolean
    Dim lower As String = Value.ToLowerCase
    Return IsDigit(Value) Or (lower >= "a" And lower <= "f")
End Sub

Private Sub GetOperatorAt(Line As String, Position As Int) As String
    Dim rest As String = Line.SubString(Position)
    If rest.StartsWith(">>>") Then Return ">>>"
    If rest.StartsWith("===") Then Return "==="
    If rest.StartsWith("!==") Then Return "!=="
    If rest.StartsWith("**=") Then Return "**="
    If rest.StartsWith(">>=") Then Return ">>="
    If rest.StartsWith("<<=") Then Return "<<="
    If rest.StartsWith("=>") Then Return "=>"
    If rest.StartsWith("->") Then Return "->"
    If rest.StartsWith("==") Then Return "=="
    If rest.StartsWith("!=") Then Return "!="
    If rest.StartsWith("<>") Then Return "<>"
    If rest.StartsWith(">=") Then Return ">="
    If rest.StartsWith("<=") Then Return "<="
    If rest.StartsWith("&&") Then Return "&&"
    If rest.StartsWith("||") Then Return "||"
    If rest.StartsWith("??") Then Return "??"
    If rest.StartsWith("?.") Then Return "?."
    If rest.StartsWith("++") Then Return "++"
    If rest.StartsWith("--") Then Return "--"
    If rest.StartsWith("+=") Then Return "+="
    If rest.StartsWith("-=") Then Return "-="
    If rest.StartsWith("*=") Then Return "*="
    If rest.StartsWith("/=") Then Return "/="
    If rest.StartsWith("%=") Then Return "%="
    If rest.StartsWith("&=") Then Return "&="
    If rest.StartsWith("|=") Then Return "|="
    If rest.StartsWith("^=") Then Return "^="
    If rest.StartsWith("<<") Then Return "<<"
    If rest.StartsWith(">>") Then Return ">>"
    If rest.StartsWith("**") Then Return "**"
    If rest.StartsWith(":=") Then Return ":="
    If "+-*/%=!<>&|^~".Contains(Line.SubString2(Position, Position + 1)) Then
        Return Line.SubString2(Position, Position + 1)
    End If
    Return ""
End Sub

Private Sub IsDigit(Value As String) As Boolean
    Return Value >= "0" And Value <= "9"
End Sub

Private Sub IsIdentifierStart(Value As String) As Boolean
    Return (Value >= "a" And Value <= "z") Or (Value >= "A" And Value <= "Z") Or Value = "_" Or Value = "$"
End Sub

Private Sub IsIdentifierPart(Value As String) As Boolean
    Return IsIdentifierStart(Value) Or IsDigit(Value)
End Sub

Private Sub AddToken(Target As List, Value As String, Kind As String)
    If Value.Length = 0 Then Return
    Dim token As Map
    token.Initialize
    token.Put("Text", Value)
    token.Put("Kind", Kind)
    Target.Add(token)
End Sub
