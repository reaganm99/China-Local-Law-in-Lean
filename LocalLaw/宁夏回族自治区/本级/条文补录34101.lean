import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第一条（节选）　根据《中华人民共和国国防法》
明示文件的援引方式与条款定位
-/
def namedReference_256171ac2db3_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防法" "" = some true)
theorem rule_256171ac2db3_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_256171ac2db3_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防法" "" = some true := by simp [namedReference_256171ac2db3_1]
example : namedReference_256171ac2db3_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防法" && c == "")) = true := by decide
example : namedReference_256171ac2db3_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_256171ac2db3_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_256171ac2db3_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第一条（节选）　根据《中华人民共和国人民防空法》
明示文件的援引方式与条款定位
-/
def namedReference_9d7d8f4f1e0e_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国人民防空法" "" = some true)
theorem rule_9d7d8f4f1e0e_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_9d7d8f4f1e0e_1 m "依据" r = true ↔ r m "依据" "中华人民共和国人民防空法" "" = some true := by simp [namedReference_9d7d8f4f1e0e_1]
example : namedReference_9d7d8f4f1e0e_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国人民防空法" && c == "")) = true := by decide
example : namedReference_9d7d8f4f1e0e_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_9d7d8f4f1e0e_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_9d7d8f4f1e0e_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_d3b9d52bebc2_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_d3b9d52bebc2_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_d3b9d52bebc2_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_d3b9d52bebc2_1]
example : namedReference_d3b9d52bebc2_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_d3b9d52bebc2_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_d3b9d52bebc2_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_d3b9d52bebc2_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十一条（节选）　按照《工伤保险条例》
明示文件的援引方式与条款定位
-/
def namedReference_d13b2347e786_21 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "工伤保险条例" "" = some true)
theorem rule_d13b2347e786_21 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_d13b2347e786_21 m "依照" r = true ↔ r m "依照" "工伤保险条例" "" = some true := by simp [namedReference_d13b2347e786_21]
example : namedReference_d13b2347e786_21 1 "依照" (fun i _ t c => some (i == 1 && t == "工伤保险条例" && c == "")) = true := by decide
example : namedReference_d13b2347e786_21 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_d13b2347e786_21 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_d13b2347e786_21 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
