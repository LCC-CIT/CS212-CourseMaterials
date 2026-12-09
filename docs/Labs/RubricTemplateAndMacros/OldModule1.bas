Attribute VB_Name = "GradeReport"
Option Explicit

' Copies the grade report on the active sheet to the clipboard as plain text,
' one line per requirement, so it can be pasted into an LMS feedback comment
' (Canvas, Moodle, etc.).
'
' Line format:   Actual/Points  Requirement - Comment
'
' Rows are found by their labels in column A ("Requirements" and "Total:"),
' so this works on any rubric laid out like the CS 212 Grade sheets:
'   A = requirement, B = points, C = actual, E = comment.
'
' To use it: import this file into the workbook (VBA editor > File > Import File),
' then add a Form Control button on the Grade sheet and assign CopyGradeReport.

Private Const REPORT_SHEET As String = "ReportText"

Public Sub CopyGradeReport()
    Dim src As Worksheet
    Set src = ActiveSheet

    Dim headerRow As Long, totalRow As Long
    headerRow = ReportFindRow(src, "Requirements")
    totalRow = ReportFindRow(src, "Total:")
    If headerRow = 0 Or totalRow = 0 Or totalRow < headerRow Then
        MsgBox "Couldn't find the ""Requirements"" and ""Total:"" rows in column A.", vbExclamation
        Exit Sub
    End If

    Dim dash As String
    dash = " " & ChrW(8212) & " "   ' em dash between requirement and comment

    Dim lines As New Collection

    ' Overall comment (A2) and intro line (A4), if they're filled in
    AddLine lines, CellText(src.Range("A2"))
    AddBlankLine lines
    AddLine lines, CellText(src.Range("A4"))
    AddBlankLine lines

    Dim r As Long
    Dim req As String, pts As String, actual As String, comment As String
    For r = headerRow + 1 To totalRow - 1
        req = CellText(src.Cells(r, 1))
        pts = CellText(src.Cells(r, 2))
        actual = CellText(src.Cells(r, 3))
        comment = CellText(src.Cells(r, 5))

        If req = "" And pts = "" Then
            ' Blank row: separates sections
            AddBlankLine lines
        ElseIf pts <> "" And IsNumeric(pts) Then
            ' Requirement with points
            Dim itemLine As String
            itemLine = actual & "/" & pts & "  " & req
            If comment <> "" Then
                itemLine = itemLine & dash & comment
            End If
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

    ' Total
    AddBlankLine lines
    lines.Add "Total: " & CellText(src.Cells(totalRow, 3)) & "/" & CellText(src.Cells(totalRow, 2))

    ' Write the lines into column A of a hidden sheet, one per cell, and copy them.
    ' Excel puts copied cells on the clipboard as plain text, one line per cell,
    ' which works the same in Excel for Mac and Windows.
    Dim rpt As Worksheet
    Set rpt = GetReportSheet(src.Parent)
    rpt.Columns(1).Clear
    rpt.Columns(1).NumberFormat = "@"   ' Text, so "2/2" isn't turned into a date

    Dim i As Long
    For i = 1 To lines.Count
        rpt.Cells(i, 1).Value = lines(i)
    Next i

    rpt.Range(rpt.Cells(1, 1), rpt.Cells(lines.Count, 1)).Copy
    src.Activate

    MsgBox "The grade report is on the clipboard. Paste it into the comment box." & vbNewLine & vbNewLine & _
           "In a rich-text editor (such as Moodle's), paste as plain text: " & _
           "Ctrl+Shift+V (Windows) or Cmd+Shift+Option+V (Mac).", vbInformation
End Sub

' Finds a label in column A of the sheet and returns its row (0 when it isn't there).
Private Function ReportFindRow(ws As Worksheet, label As String) As Long
    Dim lastRow As Long, r As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    For r = 1 To lastRow
        If Trim(CStr(ws.Cells(r, 1).Text)) = label Then
            ReportFindRow = r
            Exit Function
        End If
    Next r
    ReportFindRow = 0
End Function

' The cell's displayed text, on one line (line breaks and tabs become spaces).
Private Function CellText(c As Range) As String
    Dim s As String
    s = CStr(c.Text)
    s = Replace(s, vbCrLf, " ")
    s = Replace(s, vbCr, " ")
    s = Replace(s, vbLf, " ")
    s = Replace(s, vbTab, " ")
    CellText = Trim(s)
End Function

' Adds a line unless it's empty.
Private Sub AddLine(lines As Collection, s As String)
    If s <> "" Then
        lines.Add s
    End If
End Sub

' Adds a blank line, but never two in a row and never at the top.
Private Sub AddBlankLine(lines As Collection)
    If lines.Count = 0 Then Exit Sub
    If lines(lines.Count) <> "" Then
        lines.Add ""
    End If
End Sub

' Returns the hidden sheet that holds the report text, creating it the first time.
Private Function GetReportSheet(wb As Workbook) As Worksheet
    Dim ws As Worksheet
    On Error Resume Next
    Set ws = wb.Worksheets(REPORT_SHEET)
    On Error GoTo 0

    If ws Is Nothing Then
        Dim current As Worksheet
        Set current = ActiveSheet
        Set ws = wb.Worksheets.Add(After:=wb.Worksheets(wb.Worksheets.Count))
        ws.Name = REPORT_SHEET
        ws.Visible = xlSheetHidden
        current.Activate
    End If

    Set GetReportSheet = ws
End Function
