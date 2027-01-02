unit umacmenu;

{
  MIT License

  KIM-1 Simulator Copyright (c) 2019, 2026 Hans Otten
  This file Copyright (c) 2027 Eduardo Casino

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

{ Menus on macOS

  macOS reads the entries of the menus by opening them without showing them.
  When an entry of the menu bar has no submenu, the LCL takes that as a click,
  and the form of that entry appears by itself. }

{$mode objfpc}{$H+}
{$modeswitch objectivec1}

interface

uses
  CocoaAll, CocoaMenus;

type
  TSimulatedOpening = objccategory(TCocoaMenu)
    procedure SimulateOpening(AOptions: NSUInteger); message '_simulateOpening:';
  end;

implementation

procedure TSimulatedOpening.SimulateOpening(AOptions: NSUInteger);
begin
  { Empty, so that macOS does not click on the entries that it reads }
end;

end.
