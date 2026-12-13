import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_6a3d19fac669_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_6a3d19fac669_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_6a3d19fac669_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_6a3d19fac669_1]
example : namedReference_6a3d19fac669_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_6a3d19fac669_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_6a3d19fac669_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_6a3d19fac669_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十二条（节选）　按照《中华人民共和国国防教育法》的有关规定
明示文件的援引方式与条款定位
-/
def namedReference_6a3d19fac669_22 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_6a3d19fac669_22 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_6a3d19fac669_22 m "依照" r = true ↔ r m "依照" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_6a3d19fac669_22]
example : namedReference_6a3d19fac669_22 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_6a3d19fac669_22 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_6a3d19fac669_22 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_6a3d19fac669_22 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第一条（节选）　根据《中华人民共和国清洁生产促进法》
明示文件的援引方式与条款定位
-/
def namedReference_60933b87521f_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国清洁生产促进法" "" = some true)
theorem rule_60933b87521f_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_60933b87521f_1 m "依据" r = true ↔ r m "依据" "中华人民共和国清洁生产促进法" "" = some true := by simp [namedReference_60933b87521f_1]
example : namedReference_60933b87521f_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国清洁生产促进法" && c == "")) = true := by decide
example : namedReference_60933b87521f_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_60933b87521f_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_60933b87521f_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十五条（节选）　依照《湖南省见义勇为人员奖励和保护条例》的规定
明示文件的援引方式与条款定位
-/
def namedReference_786122e6c2d3_25 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "湖南省见义勇为人员奖励和保护条例" "" = some true)
theorem rule_786122e6c2d3_25 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_786122e6c2d3_25 m "依照" r = true ↔ r m "依照" "湖南省见义勇为人员奖励和保护条例" "" = some true := by simp [namedReference_786122e6c2d3_25]
example : namedReference_786122e6c2d3_25 1 "依照" (fun i _ t c => some (i == 1 && t == "湖南省见义勇为人员奖励和保护条例" && c == "")) = true := by decide
example : namedReference_786122e6c2d3_25 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_786122e6c2d3_25 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_786122e6c2d3_25 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
