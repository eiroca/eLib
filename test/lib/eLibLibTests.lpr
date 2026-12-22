(* GPL > 3.0
Copyright (C) 1996-2026 eIrOcA Enrico Croce & Simona Burzio

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
*)
(*
 @author(Enrico Croce)
*)
program eLibLibTests;

{$mode objfpc}{$H+}

uses
  Classes,
  consoletestrunner,
  TestLibComplex,
  TestLibCore,
  TestLibHashList,
  TestLibMath,
  TestLibStat,
  TestLibSystem;

type
  TLibTestRunner = class(TTestRunner)
  end;

var
  App: TLibTestRunner;

begin
  DefaultFormat := fPlain;
  DefaultRunAllTests := True;
  App := TLibTestRunner.Create(nil);
  try
    App.Initialize;
    App.Title := 'eLib library unit tests';
    App.Run;
  finally
    App.Free;
  end;
end.
