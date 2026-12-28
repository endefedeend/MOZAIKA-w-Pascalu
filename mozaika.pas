uses
  raylib, rlgl, sysutils;          { rlgl tylko dla rlDrawRenderBatchActive }

const
  RozmiarSiatki   = 13;
  RozmiarKomorki  = 65;
  RozmiarOkna     = RozmiarSiatki * RozmiarKomorki;
  LiczbaKlatek    = 11;
  LiczbaKsztaltow = 3;

var
  paleta: array[0..4] of TColor;
  i, j, frame, x, y, shape, colorIdx: Integer;

begin
  Randomize;

  paleta[0] := GREEN;
  paleta[1] := BLUE;
  paleta[2] := RED;
  paleta[3] := YELLOW;
  paleta[4] := PURPLE;

  InitWindow(RozmiarOkna, RozmiarOkna, 'Mozaika');
  SetTargetFPS(60);

  for frame := 0 to LiczbaKlatek - 1 do
  begin
    if WindowShouldClose() then Break;

    BeginDrawing();
      ClearBackground(BLACK);

      for i := 0 to RozmiarSiatki - 1 do
        for j := 0 to RozmiarSiatki - 1 do
        begin
          x := i * RozmiarKomorki;
          y := j * RozmiarKomorki;

          shape := Random(LiczbaKsztaltow);
          colorIdx := Random(High(paleta) + 1);
          case shape of
            0: DrawCircle(
                 x + RozmiarKomorki div 2,
                 y + RozmiarKomorki div 2,
                 RozmiarKomorki * 0.4,
                 paleta[colorIdx]
               );
            1: DrawRectangle(x, y, RozmiarKomorki, RozmiarKomorki, paleta[colorIdx]);
            2: DrawTriangle(
                 Vector2Create(x, y + RozmiarKomorki),
                 Vector2Create(x + RozmiarKomorki, y + RozmiarKomorki),
                 Vector2Create(x + RozmiarKomorki div 2, y),
                 paleta[colorIdx]
               );
          end;
        end;

      rlDrawRenderBatchActive();   { wysyła zakolejkowane kształty na framebuffer }
      TakeScreenshot(PChar('mozaika_' + IntToStr(frame) + '.png'));
    EndDrawing();
  end;

  CloseWindow;
end.
