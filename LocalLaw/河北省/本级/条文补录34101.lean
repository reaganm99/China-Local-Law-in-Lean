import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第一条（节选）　根据《中华人民共和国国防法》
明示文件的援引方式与条款定位
-/
def namedReference_a614a187900b_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防法" "" = some true)
theorem rule_a614a187900b_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_a614a187900b_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防法" "" = some true := by simp [namedReference_a614a187900b_1]
example : namedReference_a614a187900b_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防法" && c == "")) = true := by decide
example : namedReference_a614a187900b_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_a614a187900b_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_a614a187900b_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第一条（节选）　根据《中华人民共和国人民防空法》的规定
明示文件的援引方式与条款定位
-/
def namedReference_028a31227bda_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国人民防空法" "" = some true)
theorem rule_028a31227bda_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_028a31227bda_1 m "依据" r = true ↔ r m "依据" "中华人民共和国人民防空法" "" = some true := by simp [namedReference_028a31227bda_1]
example : namedReference_028a31227bda_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国人民防空法" && c == "")) = true := by decide
example : namedReference_028a31227bda_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_028a31227bda_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_028a31227bda_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十条（节选）　符合《中华人民共和国教师法》规定
明示文件的援引方式与条款定位
-/
def namedReference_63b1c111e238_10 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "符合" ∧ record matter mode "中华人民共和国教师法" "" = some true)
theorem rule_63b1c111e238_10 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_63b1c111e238_10 m "符合" r = true ↔ r m "符合" "中华人民共和国教师法" "" = some true := by simp [namedReference_63b1c111e238_10]
example : namedReference_63b1c111e238_10 1 "符合" (fun i _ t c => some (i == 1 && t == "中华人民共和国教师法" && c == "")) = true := by decide
example : namedReference_63b1c111e238_10 2 "符合" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_63b1c111e238_10 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_63b1c111e238_10 1 "符合" (fun _ _ _ _ => none) = false := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十条（节选）　依照《中华人民共和国治安管理处罚法》的有关规定
明示文件的援引方式与条款定位
-/
def namedReference_5fe9abf6c46b_30 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国治安管理处罚法" "" = some true)
theorem rule_5fe9abf6c46b_30 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_5fe9abf6c46b_30 m "依照" r = true ↔ r m "依照" "中华人民共和国治安管理处罚法" "" = some true := by simp [namedReference_5fe9abf6c46b_30]
example : namedReference_5fe9abf6c46b_30 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国治安管理处罚法" && c == "")) = true := by decide
example : namedReference_5fe9abf6c46b_30 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_5fe9abf6c46b_30 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_5fe9abf6c46b_30 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十六条（节选）　符合《中华人民共和国食品安全法》的相关规定
明示文件的援引方式与条款定位
-/
def namedReference_47ccbc2a936c_16 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "符合" ∧ record matter mode "中华人民共和国食品安全法" "" = some true)
theorem rule_47ccbc2a936c_16 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_47ccbc2a936c_16 m "符合" r = true ↔ r m "符合" "中华人民共和国食品安全法" "" = some true := by simp [namedReference_47ccbc2a936c_16]
example : namedReference_47ccbc2a936c_16 1 "符合" (fun i _ t c => some (i == 1 && t == "中华人民共和国食品安全法" && c == "")) = true := by decide
example : namedReference_47ccbc2a936c_16 2 "符合" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_47ccbc2a936c_16 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_47ccbc2a936c_16 1 "符合" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
