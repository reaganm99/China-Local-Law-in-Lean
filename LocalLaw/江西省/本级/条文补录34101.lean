import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十六条（节选）　依据《总体规划》
明示文件的援引方式与条款定位
-/
def namedReference_ecad950d4b36_16 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "总体规划" "" = some true)
theorem rule_ecad950d4b36_16 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_ecad950d4b36_16 m "依据" r = true ↔ r m "依据" "总体规划" "" = some true := by simp [namedReference_ecad950d4b36_16]
example : namedReference_ecad950d4b36_16 1 "依据" (fun i _ t c => some (i == 1 && t == "总体规划" && c == "")) = true := by decide
example : namedReference_ecad950d4b36_16 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_ecad950d4b36_16 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_ecad950d4b36_16 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_6946faa686b2_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_6946faa686b2_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_6946faa686b2_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_6946faa686b2_1]
example : namedReference_6946faa686b2_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_6946faa686b2_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_6946faa686b2_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_6946faa686b2_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十条（节选）　依照《中华人民共和国治安管理处罚法》的有关规定
明示文件的援引方式与条款定位
-/
def namedReference_313f0374b5f5_40 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国治安管理处罚法" "" = some true)
theorem rule_313f0374b5f5_40 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_313f0374b5f5_40 m "依照" r = true ↔ r m "依照" "中华人民共和国治安管理处罚法" "" = some true := by simp [namedReference_313f0374b5f5_40]
example : namedReference_313f0374b5f5_40 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国治安管理处罚法" && c == "")) = true := by decide
example : namedReference_313f0374b5f5_40 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_313f0374b5f5_40 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_313f0374b5f5_40 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
