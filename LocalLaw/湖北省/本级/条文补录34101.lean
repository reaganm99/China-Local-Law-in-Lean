import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第二十条（节选）　依照《中华人民共和国行政诉讼法》
明示文件的援引方式与条款定位
-/
def namedReference_767fbe7d3fb1_20 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "中华人民共和国行政诉讼法" "" = some true)
theorem rule_767fbe7d3fb1_20 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_767fbe7d3fb1_20 m "依照" r = true ↔ r m "依照" "中华人民共和国行政诉讼法" "" = some true := by simp [namedReference_767fbe7d3fb1_20]
example : namedReference_767fbe7d3fb1_20 1 "依照" (fun i _ t c => some (i == 1 && t == "中华人民共和国行政诉讼法" && c == "")) = true := by decide
example : namedReference_767fbe7d3fb1_20 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_767fbe7d3fb1_20 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_767fbe7d3fb1_20 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第八条（节选）　按《湖北省土地管理实施办法》规定
明示文件的援引方式与条款定位
-/
def namedReference_f689939c800a_8 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "湖北省土地管理实施办法" "" = some true)
theorem rule_f689939c800a_8 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_f689939c800a_8 m "依照" r = true ↔ r m "依照" "湖北省土地管理实施办法" "" = some true := by simp [namedReference_f689939c800a_8]
example : namedReference_f689939c800a_8 1 "依照" (fun i _ t c => some (i == 1 && t == "湖北省土地管理实施办法" && c == "")) = true := by decide
example : namedReference_f689939c800a_8 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_f689939c800a_8 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_f689939c800a_8 1 "依照" (fun _ _ _ _ => none) = false := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五十六条（节选）　参照《中华人民共和国种子法》
明示文件的援引方式与条款定位
-/
def namedReference_359a14a5b043_56 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "参照" ∧ record matter mode "中华人民共和国种子法" "" = some true)
theorem rule_359a14a5b043_56 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_359a14a5b043_56 m "参照" r = true ↔ r m "参照" "中华人民共和国种子法" "" = some true := by simp [namedReference_359a14a5b043_56]
example : namedReference_359a14a5b043_56 1 "参照" (fun i _ t c => some (i == 1 && t == "中华人民共和国种子法" && c == "")) = true := by decide
example : namedReference_359a14a5b043_56 2 "参照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_359a14a5b043_56 1 "依照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_359a14a5b043_56 1 "参照" (fun _ _ _ _ => none) = false := by decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十六条（节选）　按《湖北省罚没收入管理办法》
明示文件的援引方式与条款定位
-/
def namedReference_1e422418cc69_26 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "湖北省罚没收入管理办法" "" = some true)
theorem rule_1e422418cc69_26 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_1e422418cc69_26 m "依照" r = true ↔ r m "依照" "湖北省罚没收入管理办法" "" = some true := by simp [namedReference_1e422418cc69_26]
example : namedReference_1e422418cc69_26 1 "依照" (fun i _ t c => some (i == 1 && t == "湖北省罚没收入管理办法" && c == "")) = true := by decide
example : namedReference_1e422418cc69_26 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_1e422418cc69_26 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_1e422418cc69_26 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
