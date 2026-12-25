unit uttyrx;

{
  MIT License

  KIM-1 Simulator Copyright (c) 2019, 2026 Hans Otten
  This file Copyright (c) 2026 Eduardo Casino

  Permission is hereby granted, free of charge, to any person obtaining a copy
  of this software and associated documentation files (the "Software"), to deal
  in the Software without restriction, including without limitation the rights
  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
  copies of the Software, and to permit persons to whom the Software is
  furnished to do so, subject to the following conditions:

  The above copyright notice and this permission notice shall be included in all
  copies or substantial portions of the Software.

  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
  SOFTWARE.
  }

{ KIM-1 TTY receive line (PA7 of the 6530-002)

  One character is sent as an 8N1 frame: start bit (0), 8 data bits with the
  least significant first, stop bit (1). The line idles at 1.
  Bit times are in CPU cycles. }

{$mode objfpc}{$H+}

interface

type
  TTtyRxLine = class
  private
    FActive: Boolean;
    FChar: Char;
    FFrame: Integer;
    FBitTime: Integer;
    FElapsed: Integer;
  public
    procedure Reset;
    procedure Start(AChar: Char; ABitTime: Integer);
    function Level: Byte;
    function Take: Char;
    function Tick(ACycles: Integer): Boolean;

    property Active: Boolean read FActive;
    property LastChar: Char read FChar;
  end;

implementation

const
  FrameBits = 10;

procedure TTtyRxLine.Reset;
begin
  FActive := False;
end;

procedure TTtyRxLine.Start(AChar: Char; ABitTime: Integer);
begin
  FChar    := AChar;
  { Sent from bit 0 up: start bit, data bits, stop bit }
  FFrame   := $200 or (Ord(AChar) shl 1);
  FBitTime := ABitTime;
  FElapsed := 0;
  FActive  := True;
end;

{ Level of PA7, in bit 7 }
function TTtyRxLine.Level: Byte;
begin
  if FActive and not Odd(FFrame shr (FElapsed div FBitTime)) then
    Result := $00
  else
    Result := $80;
end;

{ Return the character being sent and cancel its frame }
function TTtyRxLine.Take: Char;
begin
  Result  := FChar;
  FActive := False;
end;

{ Return True when the frame ends in this tick }
function TTtyRxLine.Tick(ACycles: Integer): Boolean;
begin
  if not FActive then
    Exit(False);
  Inc(FElapsed, ACycles);
  FActive := FElapsed < FrameBits * FBitTime;
  Result  := not FActive;
end;

end.
