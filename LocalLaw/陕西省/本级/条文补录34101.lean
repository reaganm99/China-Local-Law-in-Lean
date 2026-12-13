import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_828322b7f24b_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_828322b7f24b_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_828322b7f24b_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_828322b7f24b_1]
example : namedReference_828322b7f24b_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_828322b7f24b_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_828322b7f24b_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_828322b7f24b_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第八十一条（节选）　依照《中华人民共和国民法典》
明示文件的援引方式与条款定位
-/
def namedReference_a983eb2c3aed_81 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国民法典" "" = some true)
theorem rule_a983eb2c3aed_81 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_a983eb2c3aed_81 m "依照" r = true ↔ r m "依照" "中华人民共和国民法典" "" = some true := by simp [namedReference_a983eb2c3aed_81]
example : namedReference_a983eb2c3aed_81 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国民法典" && c == "")) = true := by decide
example : namedReference_a983eb2c3aed_81 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_a983eb2c3aed_81 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_a983eb2c3aed_81 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十六条（节选）　按照《中华人民共和国畜牧法》
明示文件的援引方式与条款定位
-/
def namedReference_68a00af2e0b4_46 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国畜牧法" "" = some true)
theorem rule_68a00af2e0b4_46 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_68a00af2e0b4_46 m "依照" r = true ↔ r m "依照" "中华人民共和国畜牧法" "" = some true := by simp [namedReference_68a00af2e0b4_46]
example : namedReference_68a00af2e0b4_46 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国畜牧法" && c == "")) = true := by decide
example : namedReference_68a00af2e0b4_46 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_68a00af2e0b4_46 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_68a00af2e0b4_46 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
