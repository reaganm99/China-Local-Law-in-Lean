import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_0038ef84349d_8 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_0038ef84349d_8 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0038ef84349d_8 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_0038ef84349d_8]
example : linked_0038ef84349d_8 true true (fun _ _ _ => some true) = true := by decide
example : linked_0038ef84349d_8 true true (fun _ _ _ => some false) = false := by decide
example : linked_0038ef84349d_8 true true (fun _ _ _ => none) = false := by decide
example : linked_0038ef84349d_8 false true (fun _ _ _ => some true) = false := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_0038ef84349d_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_0038ef84349d_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0038ef84349d_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_0038ef84349d_9]
example : linked_0038ef84349d_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_0038ef84349d_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_0038ef84349d_9 true true (fun _ _ _ => none) = false := by decide
example : linked_0038ef84349d_9 false true (fun _ _ _ => some true) = false := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_94c68ecf1065_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_94c68ecf1065_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_94c68ecf1065_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_94c68ecf1065_16]
example : linked_94c68ecf1065_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_94c68ecf1065_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_94c68ecf1065_16 true true (fun _ _ _ => none) = false := by decide
example : linked_94c68ecf1065_16 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
