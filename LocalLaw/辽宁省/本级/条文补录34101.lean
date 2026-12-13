import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十一条（节选）　按照《征兵政治考核工作规定》
明示文件的援引方式与条款定位
-/
def namedReference_766e483c27e4_11 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "征兵政治考核工作规定" "" = some true)
theorem rule_766e483c27e4_11 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_766e483c27e4_11 m "依照" r = true ↔ r m "依照" "征兵政治考核工作规定" "" = some true := by simp [namedReference_766e483c27e4_11]
example : namedReference_766e483c27e4_11 1 "依照" (fun i _ t c => some (i == 1 && t == "征兵政治考核工作规定" && c == "")) = true := by decide
example : namedReference_766e483c27e4_11 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_766e483c27e4_11 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_766e483c27e4_11 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第一条（节选）　根据《中华人民共和国人民防空法》
明示文件的援引方式与条款定位
-/
def namedReference_20e410d2e192_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国人民防空法" "" = some true)
theorem rule_20e410d2e192_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_20e410d2e192_1 m "依据" r = true ↔ r m "依据" "中华人民共和国人民防空法" "" = some true := by simp [namedReference_20e410d2e192_1]
example : namedReference_20e410d2e192_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国人民防空法" && c == "")) = true := by decide
example : namedReference_20e410d2e192_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_20e410d2e192_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_20e410d2e192_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》
明示文件的援引方式与条款定位
-/
def namedReference_8b7aaf407bf8_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国矿山安全法" "" = some true)
theorem rule_8b7aaf407bf8_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_8b7aaf407bf8_1 m "依据" r = true ↔ r m "依据" "中华人民共和国矿山安全法" "" = some true := by simp [namedReference_8b7aaf407bf8_1]
example : namedReference_8b7aaf407bf8_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国矿山安全法" && c == "")) = true := by decide
example : namedReference_8b7aaf407bf8_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_8b7aaf407bf8_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_8b7aaf407bf8_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三条（节选）　遵守《野生动物保护法》
明示文件的援引方式与条款定位
-/
def namedReference_031e4642103b_3 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "遵守" ∧ record matter mode "野生动物保护法" "" = some true)
theorem rule_031e4642103b_3 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_031e4642103b_3 m "遵守" r = true ↔ r m "遵守" "野生动物保护法" "" = some true := by simp [namedReference_031e4642103b_3]
example : namedReference_031e4642103b_3 1 "遵守" (fun i _ t c => some (i == 1 && t == "野生动物保护法" && c == "")) = true := by decide
example : namedReference_031e4642103b_3 2 "遵守" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_031e4642103b_3 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_031e4642103b_3 1 "遵守" (fun _ _ _ _ => none) = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十五条（节选）　依照《中华人民共和国船舶进出渔港签证办法》
明示文件的援引方式与条款定位
-/
def namedReference_4b4d8eff6f11_45 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国船舶进出渔港签证办法" "" = some true)
theorem rule_4b4d8eff6f11_45 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_4b4d8eff6f11_45 m "依照" r = true ↔ r m "依照" "中华人民共和国船舶进出渔港签证办法" "" = some true := by simp [namedReference_4b4d8eff6f11_45]
example : namedReference_4b4d8eff6f11_45 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国船舶进出渔港签证办法" && c == "")) = true := by decide
example : namedReference_4b4d8eff6f11_45 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_4b4d8eff6f11_45 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_4b4d8eff6f11_45 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十一条（节选）　按照《中华人民共和国计量法实施细则》有关规定
明示文件的援引方式与条款定位
-/
def namedReference_f7b27afeea21_41 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国计量法实施细则" "" = some true)
theorem rule_f7b27afeea21_41 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_f7b27afeea21_41 m "依照" r = true ↔ r m "依照" "中华人民共和国计量法实施细则" "" = some true := by simp [namedReference_f7b27afeea21_41]
example : namedReference_f7b27afeea21_41 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国计量法实施细则" && c == "")) = true := by decide
example : namedReference_f7b27afeea21_41 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_f7b27afeea21_41 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_f7b27afeea21_41 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
