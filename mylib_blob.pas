unit mylib_blob;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Jpeg, ExtCtrls;

procedure SaveImageToBlob(AField: TBlobField; AImage: TImage);
procedure LoadImageFromBlob(AField: TBlobField; AImage: TImage);
procedure ClearBlob(AField: TBlobField);

implementation

procedure SaveImageToBlob(AField: TBlobField; AImage: TImage);
var
  Stream: TMemoryStream;
  Jpg: TJpegImage;
begin
  if AImage.Picture.Graphic = nil then
  begin
    AField.Clear;
    Exit;
  end;

  Stream := TMemoryStream.Create;
  try
    if AImage.Picture.Graphic is TJpegImage then
      AImage.Picture.Graphic.SaveToStream(Stream)
    else
    begin
      Jpg := TJpegImage.Create;
      try
        Jpg.Assign(AImage.Picture.Graphic);
        Jpg.SaveToStream(Stream);
      finally
        Jpg.Free;
      end;
    end;
    Stream.Position := 0;
    AField.LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure LoadImageFromBlob(AField: TBlobField; AImage: TImage);
var
  Stream: TMemoryStream;
  Jpg: TJpegImage;
begin
  if AField.IsNull then
  begin
    AImage.Picture := nil;
    Exit;
  end;

  Stream := TMemoryStream.Create;
  try
    AField.SaveToStream(Stream);
    Stream.Position := 0;
    if Stream.Size > 0 then
    begin
      Jpg := TJpegImage.Create;
      try
        Jpg.LoadFromStream(Stream);
        AImage.Picture.Assign(Jpg);
      finally
        Jpg.Free;
      end;
    end
    else
      AImage.Picture := nil;
  finally
    Stream.Free;
  end;
end;

procedure ClearBlob(AField: TBlobField);
begin
  AField.Clear;
end;

end.
