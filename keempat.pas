unit keempat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, ExtCtrls, DB, Jpeg, ExtDlgs;

type
  TForm4 = class(TForm)
    LabelTitle: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtID: TDBEdit;
    edtNIM: TDBEdit;
    edtPraktikum: TDBEdit;
    btnSave: TButton;
    btnCancel: TButton;
    DBNavigator1: TDBNavigator;
    PanelPembayaran: TPanel;
    ImageBukti: TImage;
    btnUpload: TButton;
    OpenPictureDialog1: TOpenPictureDialog;
    Label4: TLabel;
    edtJumlah: TDBEdit;
    procedure btnUploadClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    { Private declarations }
    FTransactionType: string;
    FCurrentUser: string;
    procedure SetupForm;
  public
    { Public declarations }
    procedure ShowTransaction(AType, AUser: string);
  end;

var
  Form4: TForm4;

implementation

uses Unit6, mylib_blob;

{$R *.dfm}

procedure TForm4.ShowTransaction(AType, AUser: string);
begin
  FTransactionType := AType;
  FCurrentUser := AUser;
  SetupForm;
  Show;
end;

procedure TForm4.SetupForm;
begin
  PanelPembayaran.Visible := False;
  
  if FTransactionType = 'pendaftaran' then
  begin
    LabelTitle.Caption := 'Form Pendaftaran Praktikum';
    DataModule6.zqPendaftaran.Open;
    // Set auto-insert if generic user? For now just edit/add
    DBNavigator1.DataSource := DataModule6.dsPendaftaran;
    edtID.DataSource := DataModule6.dsPendaftaran;
    edtID.DataField := 'id_daftar';
    edtNIM.DataSource := DataModule6.dsPendaftaran;
    edtNIM.DataField := 'nim';
    edtPraktikum.DataSource := DataModule6.dsPendaftaran;
    edtPraktikum.DataField := 'id_praktikum';
  end
  else if FTransactionType = 'pembayaran' then
  begin
    LabelTitle.Caption := 'Form Pembayaran Praktikum';
    PanelPembayaran.Visible := True;
    DataModule6.zqPembayaran.Open;
    
    DBNavigator1.DataSource := DataModule6.dsPembayaran;
    edtID.DataSource := DataModule6.dsPembayaran;
    edtID.DataField := 'id_pembayaran';
    edtNIM.DataSource := DataModule6.dsPembayaran;
    edtNIM.DataField := 'nim';
    edtPraktikum.DataSource := DataModule6.dsPembayaran;
    edtPraktikum.DataField := 'id_praktikum';
    edtJumlah.DataSource := DataModule6.dsPembayaran;
    edtJumlah.DataField := 'jumlah_bayar';

    // Hook up image loading if record exists
    if not DataModule6.zqPembayaran.IsEmpty then
      LoadImageFromBlob(TBlobField(DataModule6.zqPembayaran.FieldByName('bukti_upload')), ImageBukti);
  end;
end;

procedure TForm4.btnUploadClick(Sender: TObject);
begin
  if OpenPictureDialog1.Execute then
  begin
    ImageBukti.Picture.LoadFromFile(OpenPictureDialog1.FileName);
    if DataModule6.zqPembayaran.State in [dsBrowse] then
      DataModule6.zqPembayaran.Edit;
      
    SaveImageToBlob(TBlobField(DataModule6.zqPembayaran.FieldByName('bukti_upload')), ImageBukti);
  end;
end;

procedure TForm4.btnSaveClick(Sender: TObject);
begin
  if FTransactionType = 'pendaftaran' then
  begin
    if DataModule6.zqPendaftaran.State in [dsEdit, dsInsert] then
      DataModule6.zqPendaftaran.Post;
  end
  else if FTransactionType = 'pembayaran' then
  begin
    if DataModule6.zqPembayaran.State in [dsEdit, dsInsert] then
      DataModule6.zqPembayaran.Post;
  end;
  ShowMessage('Data Tersimpan');
end;

end.
