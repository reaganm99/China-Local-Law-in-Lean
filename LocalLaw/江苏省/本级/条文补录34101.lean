import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十七条（节选）　依照《中华人民共和国民法典》
明示文件的援引方式与条款定位
-/
def namedReference_14effadbe613_27 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国民法典" "" = some true)
theorem rule_14effadbe613_27 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_14effadbe613_27 m "依照" r = true ↔ r m "依照" "中华人民共和国民法典" "" = some true := by simp [namedReference_14effadbe613_27]
example : namedReference_14effadbe613_27 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国民法典" && c == "")) = true := by decide
example : namedReference_14effadbe613_27 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_14effadbe613_27 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_14effadbe613_27 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_3954124550da_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_3954124550da_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_3954124550da_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_3954124550da_1]
example : namedReference_3954124550da_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_3954124550da_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_3954124550da_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_3954124550da_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十五条（节选）　按照《建设工程质量管理条例》的有关规定
明示文件的援引方式与条款定位
-/
def namedReference_51d89eaec1fd_35 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "建设工程质量管理条例" "" = some true)
theorem rule_51d89eaec1fd_35 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_51d89eaec1fd_35 m "依照" r = true ↔ r m "依照" "建设工程质量管理条例" "" = some true := by simp [namedReference_51d89eaec1fd_35]
example : namedReference_51d89eaec1fd_35 1 "依照" (fun i _ t c => some (i == 1 && t == "建设工程质量管理条例" && c == "")) = true := by decide
example : namedReference_51d89eaec1fd_35 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_51d89eaec1fd_35 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_51d89eaec1fd_35 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
