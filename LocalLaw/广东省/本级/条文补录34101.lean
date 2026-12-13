import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第一条（节选）　根据《中华人民共和国国防法》
明示文件的援引方式与条款定位
-/
def namedReference_39cdaeadabad_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防法" "" = some true)
theorem rule_39cdaeadabad_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_39cdaeadabad_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防法" "" = some true := by simp [namedReference_39cdaeadabad_1]
example : namedReference_39cdaeadabad_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防法" && c == "")) = true := by decide
example : namedReference_39cdaeadabad_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_39cdaeadabad_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_39cdaeadabad_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《广东省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e5addd50ec
原文节选
第一条（节选）　根据《中华人民共和国立法法》
明示文件的援引方式与条款定位
-/
def namedReference_f6c9033a54ef_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国立法法" "" = some true)
theorem rule_f6c9033a54ef_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_f6c9033a54ef_1 m "依据" r = true ↔ r m "依据" "中华人民共和国立法法" "" = some true := by simp [namedReference_f6c9033a54ef_1]
example : namedReference_f6c9033a54ef_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国立法法" && c == "")) = true := by decide
example : namedReference_f6c9033a54ef_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_f6c9033a54ef_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_f6c9033a54ef_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
