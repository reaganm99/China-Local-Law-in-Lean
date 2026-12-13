import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第一条（节选）　依据《中华人民共和国国家安全法》
明示文件的援引方式与条款定位
-/
def namedReference_1f71c0aa5ab6_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国家安全法" "" = some true)
theorem rule_1f71c0aa5ab6_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_1f71c0aa5ab6_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国家安全法" "" = some true := by simp [namedReference_1f71c0aa5ab6_1]
example : namedReference_1f71c0aa5ab6_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国家安全法" && c == "")) = true := by decide
example : namedReference_1f71c0aa5ab6_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_1f71c0aa5ab6_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_1f71c0aa5ab6_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第一条（节选）　根据《中华人民共和国宪法》
明示文件的援引方式与条款定位
-/
def namedReference_6a34983e078d_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国宪法" "" = some true)
theorem rule_6a34983e078d_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_6a34983e078d_1 m "依据" r = true ↔ r m "依据" "中华人民共和国宪法" "" = some true := by simp [namedReference_6a34983e078d_1]
example : namedReference_6a34983e078d_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国宪法" && c == "")) = true := by decide
example : namedReference_6a34983e078d_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_6a34983e078d_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_6a34983e078d_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第二十条（节选）　按照《中华人民共和国红十字会法》第十五条
明示文件的援引方式与条款定位
-/
def namedReference_bc1c7fcb64f3_20 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国红十字会法" "第十五条" = some true)
theorem rule_bc1c7fcb64f3_20 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_bc1c7fcb64f3_20 m "依照" r = true ↔ r m "依照" "中华人民共和国红十字会法" "第十五条" = some true := by simp [namedReference_bc1c7fcb64f3_20]
example : namedReference_bc1c7fcb64f3_20 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国红十字会法" && c == "第十五条")) = true := by decide
example : namedReference_bc1c7fcb64f3_20 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_bc1c7fcb64f3_20 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_bc1c7fcb64f3_20 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第一条（节选）　根据《中华人民共和国防洪法》
明示文件的援引方式与条款定位
-/
def namedReference_d2e42380659c_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国防洪法" "" = some true)
theorem rule_d2e42380659c_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_d2e42380659c_1 m "依据" r = true ↔ r m "依据" "中华人民共和国防洪法" "" = some true := by simp [namedReference_d2e42380659c_1]
example : namedReference_d2e42380659c_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国防洪法" && c == "")) = true := by decide
example : namedReference_d2e42380659c_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_d2e42380659c_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_d2e42380659c_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第九条（节选）　依据《中华人民共和国刑事诉讼法》
明示文件的援引方式与条款定位
-/
def namedReference_982cf178c284_9 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国刑事诉讼法" "" = some true)
theorem rule_982cf178c284_9 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_982cf178c284_9 m "依据" r = true ↔ r m "依据" "中华人民共和国刑事诉讼法" "" = some true := by simp [namedReference_982cf178c284_9]
example : namedReference_982cf178c284_9 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国刑事诉讼法" && c == "")) = true := by decide
example : namedReference_982cf178c284_9 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_982cf178c284_9 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_982cf178c284_9 1 "依据" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
