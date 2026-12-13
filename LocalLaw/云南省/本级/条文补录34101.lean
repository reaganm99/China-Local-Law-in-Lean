import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十六条（节选）　按照《烈士褒扬条例》
明示文件的援引方式与条款定位
-/
def namedReference_78a7762085a8_36 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "烈士褒扬条例" "" = some true)
theorem rule_78a7762085a8_36 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_78a7762085a8_36 m "依照" r = true ↔ r m "依照" "烈士褒扬条例" "" = some true := by simp [namedReference_78a7762085a8_36]
example : namedReference_78a7762085a8_36 1 "依照" (fun i _ t c => some (i == 1 && t == "烈士褒扬条例" && c == "")) = true := by decide
example : namedReference_78a7762085a8_36 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_78a7762085a8_36 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_78a7762085a8_36 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第一条（节选）　根据《中华人民共和国国防教育法》
明示文件的援引方式与条款定位
-/
def namedReference_d16edf810fe1_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防教育法" "" = some true)
theorem rule_d16edf810fe1_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_d16edf810fe1_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防教育法" "" = some true := by simp [namedReference_d16edf810fe1_1]
example : namedReference_d16edf810fe1_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防教育法" && c == "")) = true := by decide
example : namedReference_d16edf810fe1_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_d16edf810fe1_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_d16edf810fe1_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十八条（节选）　依照《中华人民共和国民法典》
明示文件的援引方式与条款定位
-/
def namedReference_97b28c9ae061_48 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国民法典" "" = some true)
theorem rule_97b28c9ae061_48 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_97b28c9ae061_48 m "依照" r = true ↔ r m "依照" "中华人民共和国民法典" "" = some true := by simp [namedReference_97b28c9ae061_48]
example : namedReference_97b28c9ae061_48 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国民法典" && c == "")) = true := by decide
example : namedReference_97b28c9ae061_48 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_97b28c9ae061_48 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_97b28c9ae061_48 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第一条（节选）　根据《中华人民共和国防空法》
明示文件的援引方式与条款定位
-/
def namedReference_18edefbcb7cf_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国防空法" "" = some true)
theorem rule_18edefbcb7cf_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_18edefbcb7cf_1 m "依据" r = true ↔ r m "依据" "中华人民共和国防空法" "" = some true := by simp [namedReference_18edefbcb7cf_1]
example : namedReference_18edefbcb7cf_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国防空法" && c == "")) = true := by decide
example : namedReference_18edefbcb7cf_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_18edefbcb7cf_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_18edefbcb7cf_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十九条（节选）　依照《水土保持法》的规定
明示文件的援引方式与条款定位
-/
def namedReference_0ce113956418_29 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "水土保持法" "" = some true)
theorem rule_0ce113956418_29 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_0ce113956418_29 m "依照" r = true ↔ r m "依照" "水土保持法" "" = some true := by simp [namedReference_0ce113956418_29]
example : namedReference_0ce113956418_29 1 "依照" (fun i _ t c => some (i == 1 && t == "水土保持法" && c == "")) = true := by decide
example : namedReference_0ce113956418_29 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_0ce113956418_29 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_0ce113956418_29 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
