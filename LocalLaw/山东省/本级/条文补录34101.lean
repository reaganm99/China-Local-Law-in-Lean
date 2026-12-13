import Std

/- 仅译地方条款如何援引一份具名文件。核对同一事项所用的文件、条款范围和使用方式。
   “根据、依据”只标为依据，不推断是立法依据还是具体办理依据。“参照”与依照执行分别处理。
   条号为空表示这个引文未限定到具体条，不表示援引全文。上下文、其他依据、文件版本和效力须另核。
   最后一项外部记录为同一事项以该方式实际援引指定范围是否已经核实。未核不通过本项核对。
   这里不翻译所引文件本身。 -/
namespace LocalLaw.Supplement

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第一条（节选）　根据《中华人民共和国国防法》
明示文件的援引方式与条款定位
-/
def namedReference_259f87002f4f_1 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依据" ∧ record matter mode "中华人民共和国国防法" "" = some true)
theorem rule_259f87002f4f_1 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_259f87002f4f_1 m "依据" r = true ↔ r m "依据" "中华人民共和国国防法" "" = some true := by simp [namedReference_259f87002f4f_1]
example : namedReference_259f87002f4f_1 1 "依据" (fun i _ t c => some (i == 1 && t == "中华人民共和国国防法" && c == "")) = true := by decide
example : namedReference_259f87002f4f_1 2 "依据" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_259f87002f4f_1 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_259f87002f4f_1 1 "依据" (fun _ _ _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十七条（节选）　按照《矿山安全法》
明示文件的援引方式与条款定位
-/
def namedReference_79f283f17670_37 (matter : Nat) (mode : String)
    (record : Nat → String → String → String → Option Bool) : Bool :=
  decide (mode = "依照" ∧ record matter mode "矿山安全法" "" = some true)
theorem rule_79f283f17670_37 (m : Nat) (r : Nat → String → String → String → Option Bool) :
    namedReference_79f283f17670_37 m "依照" r = true ↔ r m "依照" "矿山安全法" "" = some true := by simp [namedReference_79f283f17670_37]
example : namedReference_79f283f17670_37 1 "依照" (fun i _ t c => some (i == 1 && t == "矿山安全法" && c == "")) = true := by decide
example : namedReference_79f283f17670_37 2 "依照" (fun i _ _ _ => some (i == 1)) = false := by decide
example : namedReference_79f283f17670_37 1 "参照" (fun _ _ _ _ => some true) = false := by decide
example : namedReference_79f283f17670_37 1 "依照" (fun _ _ _ _ => none) = false := by decide

end LocalLaw.Supplement
