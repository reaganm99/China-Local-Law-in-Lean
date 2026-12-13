import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第二十条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_23c078f79e1b_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_23c078f79e1b_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_23c078f79e1b_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_23c078f79e1b_20]
example : linked_23c078f79e1b_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_23c078f79e1b_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_23c078f79e1b_20 true true (fun _ _ _ => none) = false := by decide
example : linked_23c078f79e1b_20 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第二十九条（节选）　按照本市有关规定
本地事项的依据条件与匹配结果
-/
def linked_23c078f79e1b_29 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "本市" "规定" "按照" = some true))
theorem rule_23c078f79e1b_29 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_23c078f79e1b_29 a v r = true ↔ a = true ∧ v = true ∧ (r "本市" "规定" "按照" = some true) := by
  simp [linked_23c078f79e1b_29]
example : linked_23c078f79e1b_29 true true (fun _ _ _ => some true) = true := by decide
example : linked_23c078f79e1b_29 true true (fun _ _ _ => some false) = false := by decide
example : linked_23c078f79e1b_29 true true (fun _ _ _ => none) = false := by decide
example : linked_23c078f79e1b_29 false true (fun _ _ _ => some true) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第三十二条（节选）　依照国家的有关规定
本地事项的依据条件与匹配结果
-/
def linked_23c078f79e1b_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_23c078f79e1b_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_23c078f79e1b_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_23c078f79e1b_32]
example : linked_23c078f79e1b_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_23c078f79e1b_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_23c078f79e1b_32 true true (fun _ _ _ => none) = false := by decide
example : linked_23c078f79e1b_32 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
