Attribute VB_Name = "GradingHelper"
Option Explicit

' Macros for the Grade sheet of the CS 212 rubric workbooks.
'
' The macros find cells through these workbook-level named ranges.
' Run DefineNames once (with the Grade sheet active) to create them.
'   OverallComment   A2: the comment Add Comment picks
'   ExtraComment     A3: your own notes for this student
'   ReportIntro      A4: "Here's the grade breakdown:"
'   GradeRows        the requirement rows, columns A:F
'   PossiblePoints   Points on the Total row
'   EarnedPoints     Actual on the Total row
'   StockComments    the comments listed under "Comments"
' Named ranges grow and move when you insert or delete rows inside them,
' so the macros keep working after you edit the rubric.

Private Const RANGE_NAMES As String = _
    "OverallComment,ExtraComment,ReportIntro,GradeRows,PossiblePoints,EarnedPoints,StockComments"

' Columns within GradeRows
Private Const REQUIREMENT_COL As Long = 1   ' A
Private Const POINTS_COL As Long = 2        ' B
Private Const ACTUAL_COL As Long = 3        ' C
Private Const COMMENT_COL As Long = 5       ' E
Private Const DEFAULT_COMMENT_COL As Long = 6   ' F (default comment for Reset)

' Reset puts this in OverallComment
Private Const DEFAULT_OVERALL_COMMENT As String = "Excellent work, everything is done well!"

' Add Comment picks StockComments 1 to 5 by score: more than 95%, 90%, 80%, 70%, or lower
Private Const CUTOFF_1 As Double = 0.95
Private Const CUTOFF_2 As Double = 0.9
Private Const CUTOFF_3 As Double = 0.8
Private Const CUTOFF_4 As Double = 0.7

' Copy Report writes the report into this hidden sheet, then copies it
Private Const REPORT_SHEET As String = "ReportText"


' ---------- Buttons ----------

' Reset button: every requirement gets full points and its default comment.
Public Sub ClearSheet()
    Dim items As Range, r As Long, pts As Variant

    If Not NamesAreDefined() Then Exit Sub
    If MsgBox("This will reset every row to full points and the default comment. Are you sure?", vbYesNo) <> vbYes Then Exit Sub

    ' Rows with points: Actual = Points, Comment = the default in column F.
    ' Headings and the "For Version" row (a letter, not a number) are left alone.
    Set items = Named("GradeRows")
    For r = 1 To items.Rows.Count
        pts = items.Cells(r, POINTS_COL).Value
        If Not IsEmpty(pts) And IsNumeric(pts) Then
            items.Cells(r, ACTUAL_COL).Value = pts
            items.Cells(r, COMMENT_COL).Value = items.Cells(r, DEFAULT_COMMENT_COL).Value
        End If
    Next r

    Named("OverallComment").Value = DEFAULT_OVERALL_COMMENT
    Named("ExtraComment").Value = ""   ' not ClearContents: A3 is merged with B3:E3
    AutoFitTopRows
End Sub

' Add Comment button: picks one of the stock comments by score percentage.
Public Sub AddComments()
    Dim possible As Double, score As Double, pick As Long

    If Not NamesAreDefined() Then Exit Sub
    possible = Named("PossiblePoints").Value
    score = Named("EarnedPoints").Value

    If score > possible * CUTOFF_1 Then
        pick = 1
    ElseIf score > possible * CUTOFF_2 Then
        pick = 2
    ElseIf score > possible * CUTOFF_3 Then
        pick = 3
    ElseIf score > possible * CUTOFF_4 Then
        pick = 4
    Else
        pick = 5
    End If

    Named("OverallComment").Value = Named("StockComments").Cells(pick, 1).Value
    AutoFitTopRows
End Sub

' Copy Report button: puts the grade report on the clipboard as plain text,
' one line per requirement, to paste into an LMS comment (Canvas, Moodle, etc.).
'   Line format:   Actual/Points  Requirement - Comment
Public Sub CopyGradeReport()
    Dim lines As New Collection
    Dim items As Range, r As Long
    Dim req As String, pts As String, actual As String, comment As String
    Dim itemLine As String, dash As String

    If Not NamesAreDefined() Then Exit Sub
    dash = " " & ChrW(8212) & " "   ' em dash between requirement and comment

    AddLine lines, CellText(Named("OverallComment"))
    AddLine lines, CellText(Named("ExtraComment"))
    AddBlankLine lines
    AddLine lines, CellText(Named("ReportIntro"))
    AddBlankLine lines

    Set items = Named("GradeRows")
    For r = 1 To items.Rows.Count
        req = CellText(items.Cells(r, REQUIREMENT_COL))
        pts = CellText(items.Cells(r, POINTS_COL))
        actual = CellText(items.Cells(r, ACTUAL_COL))
        comment = CellText(items.Cells(r, COMMENT_COL))

        If req = "" And pts = "" Then
            ' Blank row: separates sections
            AddBlankLine lines
        ElseIf pts <> "" And IsNumeric(pts) Then
            ' Requirement with points
            itemLine = actual & "/" & pts & "  " & req
            If comment <> "" Then itemLine = itemLine & dash & comment
            lines.Add itemLine
        ElseIf pts <> "" Then
            ' A label with a text value, e.g. "For Version" and "B"
            lines.Add req & ": " & pts
        Else
            ' Section heading, e.g. "Part 1: Tutorial Code (everyone)"
            AddBlankLine lines
            lines.Add req
        End If
    Next r

    AddBlankLine lines
    lines.Add "Total: " & CellText(Named("EarnedPoints")) & "/" & CellText(Named("PossiblePoints"))

    CopyLinesToClipboard lines

    MsgBox "The grade report is on the clipboard. Paste it into the comment box." & vbNewLine & vbNewLine & _
           "In a rich-text editor (such as Moodle's), paste as plain text: " & _
           "Ctrl+Shift+V (Windows) or Cmd+Shift+Option+V (Mac).", vbInformation
End Sub


' ---------- One-time setup ----------

' Creates (or updates) the named ranges listed at the top of this module.
' The buttons do this on their own the first time they're used, so you only need to
' run it yourself after moving the labels or adding stock comments.
' Run it with the Grade sheet active: Tools > Macro > Macros (Mac) or Alt+F8 (Windows).
Public Sub DefineNames()
    If CreateNames() Then
        MsgBox "Named ranges are set up. See Formulas > Name Manager to check them."
    End If
End Sub

' Creates the named ranges from the labels in column A of the active sheet.
' Returns False (after saying why) when the labels aren't there.
Private Function CreateNames() As Boolean
    Dim ws As Worksheet
    Dim headerRow As Long, totalRow As Long, commentsRow As Long, lastComment As Long

    Set ws = ActiveSheet
    headerRow = RowOf("Requirements")
    totalRow = RowOf("Total:")
    commentsRow = RowOf("Comments")
    If headerRow = 0 Or totalRow = 0 Or commentsRow = 0 Then
        MsgBox "Couldn't find the ""Requirements"", ""Total:"" and ""Comments"" rows in column A." & vbNewLine & _
               "Make the Grade sheet active and try again.", vbExclamation
        CreateNames = False
        Exit Function
    End If

    ' The stock comments run from the row below "Comments" to the first blank cell
    lastComment = commentsRow
    Do While Not IsEmpty(ws.Cells(lastComment + 1, "A").Value)
        lastComment = lastComment + 1
    Loop

    SetName "OverallComment", ws.Range("A2")
    SetName "ExtraComment", ws.Range("A3")
    SetName "ReportIntro", ws.Range("A4")
    SetName "GradeRows", ws.Range(ws.Cells(headerRow + 1, "A"), ws.Cells(totalRow - 1, "F"))
    SetName "PossiblePoints", ws.Cells(totalRow, "B")
    SetName "EarnedPoints", ws.Cells(totalRow, "C")
    SetName "StockComments", ws.Range(ws.Cells(commentsRow + 1, "A"), ws.Cells(lastComment, "A"))
    CreateNames = True
End Function


' ---------- Helpers ----------

' Finds a label in column A of this sheet and returns its row (0 when it isn't there).
' Used by DefineNames.
Private Function RowOf(label As String) As Long
    Dim found As Range
    Set found = ActiveSheet.Columns("A").Find(What:=label, LookIn:=xlValues, _
        LookAt:=xlWhole, MatchCase:=False)
    If found Is Nothing Then RowOf = 0 Else RowOf = found.Row
End Function

' Returns the cells a workbook-level name refers to.
Private Function Named(rangeName As String) As Range
    Set Named = ThisWorkbook.Names(rangeName).RefersToRange
End Function

' Creates or replaces a workbook-level name for a range.
Private Sub SetName(rangeName As String, target As Range)
    ThisWorkbook.Names.Add Name:=rangeName, _
        RefersTo:="='" & Replace(target.Worksheet.Name, "'", "''") & "'!" & target.Address
End Sub

'' Makes sure every name in RANGE_NAMES exists. If any are missing (the first time a
' button is used in a workbook), creates them from the labels on the active sheet,
' which is the Grade sheet because that's where the buttons are.
' Returns False if they couldn't be created.
Private Function NamesAreDefined() As Boolean
    Dim rangeName As Variant, test As Range

    For Each rangeName In Split(RANGE_NAMES, ",")
        Set test = Nothing
        On Error Resume Next
        Set test = ThisWorkbook.Names(CStr(rangeName)).RefersToRange
        On Error GoTo 0
        If test Is Nothing Then
            NamesAreDefined = CreateNames()
            Exit Function
        End If
    Next rangeName

    NamesAreDefined = True
End Function

' Fits the height of the rows at the top (overall comment, extra comment, intro).
Private Sub AutoFitTopRows()
    Union(Named("OverallComment"), Named("ExtraComment"), Named("ReportIntro")).EntireRow.AutoFit
End Sub

' The cell's displayed text, on one line (line breaks and tabs become spaces).
Private Function CellText(c As Range) As String
    Dim s As String
    s = CStr(c.Cells(1, 1).Text)
    s = Replace(s, vbCr, " ")
    s = Replace(s, vbLf, " ")
    s = Replace(s, vbTab, " ")
    CellText = Trim(s)
End Function

' Adds a line unless it's empty.
Private Sub AddLine(lines As Collection, s As String)
    If s <> "" Then lines.Add s
End Sub

' Adds a blank line, but never two in a row and never at the top.
Private Sub AddBlankLine(lines As Collection)
    If lines.Count = 0 Then Exit Sub
    If lines(lines.Count) <> "" Then lines.Add ""
End Sub

' Writes the lines one per cell into the hidden report sheet and copies them.
' Excel puts copied cells on the clipboard as plain text, one line per cell,
' which works the same in Excel for Mac and Windows.
Private Sub CopyLinesToClipboard(lines As Collection)
    Dim rpt As Worksheet, current As Worksheet, i As Long

    On Error Resume Next
    Set rpt = ThisWorkbook.Worksheets(REPORT_SHEET)
    On Error GoTo 0
    If rpt Is Nothing Then
        Set current = ActiveSheet
        Set rpt = ThisWorkbook.Worksheets.Add(After:=ThisWorkbook.Worksheets(ThisWorkbook.Worksheets.Count))
        rpt.Name = REPORT_SHEET
        rpt.Visible = xlSheetHidden
        current.Activate
    End If

    rpt.Columns(1).Clear
    rpt.Columns(1).NumberFormat = "@"   ' Text, so "2/2" isn't turned into a date
    For i = 1 To lines.Count
        rpt.Cells(i, 1).Value = lines(i)
    Next i
    rpt.Range(rpt.Cells(1, 1), rpt.Cells(lines.Count, 1)).Copy
End Sub

