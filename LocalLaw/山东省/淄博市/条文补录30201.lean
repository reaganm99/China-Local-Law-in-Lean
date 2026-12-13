import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三十三条（节选）　本条例第二十九条第（二）项至第（五）项所列的绿化资金应当专款专用
明示应办分句的履行与缺失
-/
def assess_4eb250060ce2_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "专款专用").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4eb250060ce2_33 (s c e : Bool) (f : String → Option Bool) :
    assess_4eb250060ce2_33 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "专款专用" = some true := by
  cases h : f "专款专用" with
  | none => simp [assess_4eb250060ce2_33, h]
  | some v => cases v <;> simp [assess_4eb250060ce2_33, h, and_assoc]
example : assess_4eb250060ce2_33 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4eb250060ce2_33 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4eb250060ce2_33 true true false (fun _ => none) = none := by decide
example : assess_4eb250060ce2_33 true true true (fun _ => some true) = none := by decide
example : assess_4eb250060ce2_33 true false false (fun _ => some true) = none := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十五条（节选）　应当尽量避开交通高峰时间
明示应办分句的履行与缺失
-/
def assess_a706f4520460_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "尽量避开交通高峰时间").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a706f4520460_35 (s c e : Bool) (f : String → Option Bool) :
    assess_a706f4520460_35 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "尽量避开交通高峰时间" = some true := by
  cases h : f "尽量避开交通高峰时间" with
  | none => simp [assess_a706f4520460_35, h]
  | some v => cases v <;> simp [assess_a706f4520460_35, h, and_assoc]
example : assess_a706f4520460_35 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a706f4520460_35 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a706f4520460_35 true true false (fun _ => none) = none := by decide
example : assess_a706f4520460_35 true true true (fun _ => some true) = none := by decide
example : assess_a706f4520460_35 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
