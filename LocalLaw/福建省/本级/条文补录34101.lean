import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十条（节选）　根据《平潭综合实验区总体发展规划》
明示文件的援引方式与条款定位
-/
def namedReference_f566009be44a_10 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "平潭综合实验区总体发展规划" "" = some true)
theorem rule_f566009be44a_10 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_f566009be44a_10 m "依据" r = true ↔ r m "依据" "平潭综合实验区总体发展规划" "" = some true := by simp [namedReference_f566009be44a_10]
example : namedReference_f566009be44a_10 1 "依据" (fun i _ t c => some (i == 1 && t == "平潭综合实验区总体发展规划" && c == "")) = true := by decide
example : namedReference_f566009be44a_10 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_f566009be44a_10 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_f566009be44a_10 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_05f9d2d1a38a_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_05f9d2d1a38a_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_05f9d2d1a38a_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_05f9d2d1a38a_1]
example : namedReference_05f9d2d1a38a_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_05f9d2d1a38a_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_05f9d2d1a38a_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_05f9d2d1a38a_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
