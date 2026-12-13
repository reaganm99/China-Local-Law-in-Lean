import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十八条（节选）　不得擅自处理犬只
明示禁止分句的触发与排除
-/
def assess_9ef7b94ca5c5_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "擅自处理犬只").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9ef7b94ca5c5_28 (s c e : Bool) (f : String → Option Bool) :
    assess_9ef7b94ca5c5_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "擅自处理犬只" = some true := by
  cases h : f "擅自处理犬只" with
  | none => simp [assess_9ef7b94ca5c5_28, h]
  | some v => cases v <;> simp [assess_9ef7b94ca5c5_28, h, and_assoc]
example : assess_9ef7b94ca5c5_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9ef7b94ca5c5_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9ef7b94ca5c5_28 true true false (fun _ => none) = none := by decide
example : assess_9ef7b94ca5c5_28 true true true (fun _ => some true) = none := by decide
example : assess_9ef7b94ca5c5_28 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
