import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十三条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_42f4603e0bfc_53 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_42f4603e0bfc_53 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_42f4603e0bfc_53 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_42f4603e0bfc_53]
example : linked_42f4603e0bfc_53 true true (fun _ _ _ => some true) = true := by decide
example : linked_42f4603e0bfc_53 true true (fun _ _ _ => some false) = false := by decide
example : linked_42f4603e0bfc_53 true true (fun _ _ _ => none) = false := by decide
example : linked_42f4603e0bfc_53 false true (fun _ _ _ => some true) = false := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十三条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_e83476478a4d_13 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_e83476478a4d_13 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e83476478a4d_13 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_e83476478a4d_13]
example : linked_e83476478a4d_13 true true (fun _ _ _ => some true) = true := by decide
example : linked_e83476478a4d_13 true true (fun _ _ _ => some false) = false := by decide
example : linked_e83476478a4d_13 true true (fun _ _ _ => none) = false := by decide
example : linked_e83476478a4d_13 false true (fun _ _ _ => some true) = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十二条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_3a76c6a7c110_22 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_3a76c6a7c110_22 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3a76c6a7c110_22 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_3a76c6a7c110_22]
example : linked_3a76c6a7c110_22 true true (fun _ _ _ => some true) = true := by decide
example : linked_3a76c6a7c110_22 true true (fun _ _ _ => some false) = false := by decide
example : linked_3a76c6a7c110_22 true true (fun _ _ _ => none) = false := by decide
example : linked_3a76c6a7c110_22 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
