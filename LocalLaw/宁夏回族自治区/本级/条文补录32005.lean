import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十九条（节选）　违反国家有关规定
明示不符合或违反情形的依据核验
-/
def linked_9d7d8f4f1e0e_39 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "遵守" = some false))
theorem rule_9d7d8f4f1e0e_39 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9d7d8f4f1e0e_39 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "遵守" = some false) := by
  simp [linked_9d7d8f4f1e0e_39]
example : linked_9d7d8f4f1e0e_39 true true (fun _ _ _ => some false) = true := by decide
example : linked_9d7d8f4f1e0e_39 true true (fun _ _ _ => some true) = false := by decide
example : linked_9d7d8f4f1e0e_39 true true (fun _ _ _ => none) = false := by decide
example : linked_9d7d8f4f1e0e_39 false true (fun _ _ _ => some false) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第四十条（节选）　不按照国家规定
明示不符合或违反情形的依据核验
-/
def linked_9d7d8f4f1e0e_40 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some false))
theorem rule_9d7d8f4f1e0e_40 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9d7d8f4f1e0e_40 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some false) := by
  simp [linked_9d7d8f4f1e0e_40]
example : linked_9d7d8f4f1e0e_40 true true (fun _ _ _ => some false) = true := by decide
example : linked_9d7d8f4f1e0e_40 true true (fun _ _ _ => some true) = false := by decide
example : linked_9d7d8f4f1e0e_40 true true (fun _ _ _ => none) = false := by decide
example : linked_9d7d8f4f1e0e_40 false true (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
