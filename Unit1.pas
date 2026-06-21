unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    ListBox1: TListBox;
    ListView1: TListView;
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure ListView1Click(Sender: TObject);
    procedure ListView1CustomDrawItem(Sender: TCustomListView; Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    TheSelColor, TheSelText: TColor;
    procedure SetUpLists;
  end;

var
  Form1: TForm1;

implementation
uses Vcl.Themes;  // <-- you need this to get the selection color without having to make API calls

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  Listbox1.Clear;
  ListView1.Items.Clear;
  var sCaption: string;
  for var iCnt := 1 to 20 do
  begin
    sCaption := 'Item ' + iCnt.ToString;
    ListBox1.Items.Add(sCaption);
    with ListView1.Items.Add do
    begin
      Caption := sCaption;
      SubItems.Add('SubItem 1');
      SubItems.Add('SubItem 2');
    end;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  // Get the colors of the selection background and text
  SetUpLists;
end;

procedure TForm1.ListBox1Click(Sender: TObject);
begin
//  ListView1.ClearSelection;
//  ListView1.Items[ListBox1.ItemIndex].Selected := True;
  ListView1.Selected := ListView1.Items[ListBox1.ItemIndex];
end;

procedure TForm1.ListView1Click(Sender: TObject);
begin
  if ListView1.Items.Count > 0 then
    ListBox1.ItemIndex := ListView1.Selected.Index
  else
    ListBox1.ItemIndex := -1;
end;

procedure TForm1.ListView1CustomDrawItem(Sender: TCustomListView; Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
begin
  if Item.Selected then // Is the item selected?
  begin
    // Yes, so draw the background in the selection color
    // and the text in the correct foreground color
    Sender.Canvas.Brush.Color := TheSelColor;
    Sender.Canvas.Font.Color := TheSelText;

    // Work out how big to draw things..
    var MyRect := Item.DisplayRect(drBounds);
    Sender.Canvas.FillRect(MyRect);
    Sender.Canvas.TextOut(MyRect.Left + 2, MyRect.Top, Item.Caption);
    // Prevent default drawing, which would use the 'wrong' colors
    DefaultDraw := False;
  end;

end;

procedure TForm1.SetUpLists;
begin
  // So the selection color always shows
  ListView1.HideSelection := False;
  // Save these so we don't keep making expensive calls to get the colors
  TheSelColor := TStyleManager.ActiveStyle.GetSystemColor(clHighlight);
  TheSelText := TStyleManager.ActiveStyle.GetSystemColor(clHighlightText);
end;

end.
