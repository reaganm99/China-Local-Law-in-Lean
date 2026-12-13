import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十二条（节选）　符合《中华人民共和国矿山安全法实施条例》第十条规定
明示文件的援引方式与条款定位
-/
def namedReference_c96271d04ce1_22 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "符合" ∧ record matter mode "中华人民共和国矿山安全法实施条例" "第十条" = some true)
theorem rule_c96271d04ce1_22 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_c96271d04ce1_22 m "符合" r = true ↔ r m "符合" "中华人民共和国矿山安全法实施条例" "第十条" = some true := by simp [namedReference_c96271d04ce1_22]
example : namedReference_c96271d04ce1_22 1 "符合" (fun i _ t c => some (i == 1 && t == "中华人民共和国矿山安全法实施条例" && c == "第十条")) = true := by decide
example : namedReference_c96271d04ce1_22 2 "符合" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_c96271d04ce1_22 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_c96271d04ce1_22 1 "符合" (fun _ _ _ _ => none) = false := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第一条（节选）　根据《中华人民共和国宪法》
明示文件的援引方式与条款定位
-/
def namedReference_9e9f764b8b56_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国宪法" "" = some true)
theorem rule_9e9f764b8b56_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_9e9f764b8b56_1 m "依据" r = true ↔ r m "依据" "中华人民共和国宪法" "" = some true := by simp [namedReference_9e9f764b8b56_1]
example : namedReference_9e9f764b8b56_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国宪法" && c == "")) = true := by decide
example : namedReference_9e9f764b8b56_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_9e9f764b8b56_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_9e9f764b8b56_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十三条（节选）　按照《中华人民共和国行政处罚法》的规定
明示文件的援引方式与条款定位
-/
def namedReference_c7d575a98049_53 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国行政处罚法" "" = some true)
theorem rule_c7d575a98049_53 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_c7d575a98049_53 m "依照" r = true ↔ r m "依照" "中华人民共和国行政处罚法" "" = some true := by simp [namedReference_c7d575a98049_53]
example : namedReference_c7d575a98049_53 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国行政处罚法" && c == "")) = true := by decide
example : namedReference_c7d575a98049_53 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_c7d575a98049_53 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_c7d575a98049_53 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第十九条（节选）　依照《中华人民共和国精神卫生法》有关规定
明示文件的援引方式与条款定位
-/
def namedReference_04f118b6afa8_19 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国精神卫生法" "" = some true)
theorem rule_04f118b6afa8_19 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_04f118b6afa8_19 m "依照" r = true ↔ r m "依照" "中华人民共和国精神卫生法" "" = some true := by simp [namedReference_04f118b6afa8_19]
example : namedReference_04f118b6afa8_19 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国精神卫生法" && c == "")) = true := by decide
example : namedReference_04f118b6afa8_19 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_04f118b6afa8_19 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_04f118b6afa8_19 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第四十四条（节选）　按照《中华人民共和国食品安全法》
明示文件的援引方式与条款定位
-/
def namedReference_c970b2b2d406_44 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国食品安全法" "" = some true)
theorem rule_c970b2b2d406_44 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_c970b2b2d406_44 m "依照" r = true ↔ r m "依照" "中华人民共和国食品安全法" "" = some true := by simp [namedReference_c970b2b2d406_44]
example : namedReference_c970b2b2d406_44 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国食品安全法" && c == "")) = true := by decide
example : namedReference_c970b2b2d406_44 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_c970b2b2d406_44 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_c970b2b2d406_44 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
