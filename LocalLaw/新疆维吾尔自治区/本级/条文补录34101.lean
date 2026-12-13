import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十五条（节选）　按照《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
明示文件的援引方式与条款定位
-/
def namedReference_6b08f83b555a_75 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例" "" = some true)
theorem rule_6b08f83b555a_75 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_6b08f83b555a_75 m "依照" r = true ↔ r m "依照" "新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例" "" = some true := by simp [namedReference_6b08f83b555a_75]
example : namedReference_6b08f83b555a_75 1 "依照" (fun i _ t c => some (i == 1 && t == "新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例" && c == "")) = true := by decide
example : namedReference_6b08f83b555a_75 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_6b08f83b555a_75 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_6b08f83b555a_75 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第三条（节选）　依照《森林法》
明示文件的援引方式与条款定位
-/
def namedReference_e2f21b789202_3 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "森林法" "" = some true)
theorem rule_e2f21b789202_3 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_e2f21b789202_3 m "依照" r = true ↔ r m "依照" "森林法" "" = some true := by simp [namedReference_e2f21b789202_3]
example : namedReference_e2f21b789202_3 1 "依照" (fun i _ t c => some (i == 1 && t == "森林法" && c == "")) = true := by decide
example : namedReference_e2f21b789202_3 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_e2f21b789202_3 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_e2f21b789202_3 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
