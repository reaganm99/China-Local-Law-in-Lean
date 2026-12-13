import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十三条（节选）　可以通过遥感监测等技术手段
明示选择分句的行使与保留
-/
def assess_685506ab50f3_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "通过遥感监测等技术手段").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_685506ab50f3_33 (s c e : Bool) (f : String → Option Bool) :
    assess_685506ab50f3_33 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "通过遥感监测等技术手段" = some true := by
  cases h : f "通过遥感监测等技术手段" with
  | none => simp [assess_685506ab50f3_33, h]
  | some v => cases v <;> simp [assess_685506ab50f3_33, h, and_assoc]
example : assess_685506ab50f3_33 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_685506ab50f3_33 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_685506ab50f3_33 true true false (fun _ => none) = none := by decide
example : assess_685506ab50f3_33 true true true (fun _ => some true) = none := by decide
example : assess_685506ab50f3_33 true false false (fun _ => some true) = none := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十八条（节选）　应当报经相关审批部门批准
明示应办分句的履行与缺失
-/
def assess_9f9076951686_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "报经相关审批部门批准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9f9076951686_28 (s c e : Bool) (f : String → Option Bool) :
    assess_9f9076951686_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "报经相关审批部门批准" = some true := by
  cases h : f "报经相关审批部门批准" with
  | none => simp [assess_9f9076951686_28, h]
  | some v => cases v <;> simp [assess_9f9076951686_28, h, and_assoc]
example : assess_9f9076951686_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9f9076951686_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9f9076951686_28 true true false (fun _ => none) = none := by decide
example : assess_9f9076951686_28 true true true (fun _ => some true) = none := by decide
example : assess_9f9076951686_28 true false false (fun _ => some true) = none := by decide

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十四条（节选）　卫生健康主管部门应当加强对健康教育与健康促进相关知识的培训
明示应办分句的履行与缺失
-/
def assess_b79d3df4ead1_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强对健康教育与健康促进相关知识的培训").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b79d3df4ead1_14 (s c e : Bool) (f : String → Option Bool) :
    assess_b79d3df4ead1_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强对健康教育与健康促进相关知识的培训" = some true := by
  cases h : f "加强对健康教育与健康促进相关知识的培训" with
  | none => simp [assess_b79d3df4ead1_14, h]
  | some v => cases v <;> simp [assess_b79d3df4ead1_14, h, and_assoc]
example : assess_b79d3df4ead1_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b79d3df4ead1_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b79d3df4ead1_14 true true false (fun _ => none) = none := by decide
example : assess_b79d3df4ead1_14 true true true (fun _ => some true) = none := by decide
example : assess_b79d3df4ead1_14 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
