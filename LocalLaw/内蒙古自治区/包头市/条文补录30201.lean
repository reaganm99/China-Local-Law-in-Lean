import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第二十二条（节选）　再生水利用设施的管道、水箱等设备外表应当统一为绿色
明示应办分句的履行与缺失
-/
def assess_17accc1d7e15_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统一为绿色").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_17accc1d7e15_22 (s c e : Bool) (f : String → Option Bool) :
    assess_17accc1d7e15_22 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统一为绿色" = some true := by
  cases h : f "统一为绿色" with
  | none => simp [assess_17accc1d7e15_22, h]
  | some v => cases v <;> simp [assess_17accc1d7e15_22, h, and_assoc]
example : assess_17accc1d7e15_22 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_17accc1d7e15_22 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_17accc1d7e15_22 true true false (fun _ => none) = none := by decide
example : assess_17accc1d7e15_22 true true true (fun _ => some true) = none := by decide
example : assess_17accc1d7e15_22 true false false (fun _ => some true) = none := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十四条（节选）　应当制定城市桥梁安全保护专项方案
明示应办分句的履行与缺失
-/
def assess_2adbdcce9b70_44 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "制定城市桥梁安全保护专项方案").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2adbdcce9b70_44 (s c e : Bool) (f : String → Option Bool) :
    assess_2adbdcce9b70_44 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "制定城市桥梁安全保护专项方案" = some true := by
  cases h : f "制定城市桥梁安全保护专项方案" with
  | none => simp [assess_2adbdcce9b70_44, h]
  | some v => cases v <;> simp [assess_2adbdcce9b70_44, h, and_assoc]
example : assess_2adbdcce9b70_44 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2adbdcce9b70_44 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2adbdcce9b70_44 true true false (fun _ => none) = none := by decide
example : assess_2adbdcce9b70_44 true true true (fun _ => some true) = none := by decide
example : assess_2adbdcce9b70_44 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
