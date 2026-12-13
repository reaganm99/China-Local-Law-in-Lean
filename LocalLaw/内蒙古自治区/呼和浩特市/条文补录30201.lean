import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十条（节选）　不得利用工作之便索要或者收受他人财物、刁难丧事承办人
明示禁止分句的触发与排除
-/
def assess_8804e5c6d0ff_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用工作之便索要或者收受他人财物、刁难丧事承办人").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_8804e5c6d0ff_30 (s c e : Bool) (f : String → Option Bool) :
    assess_8804e5c6d0ff_30 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用工作之便索要或者收受他人财物、刁难丧事承办人" = some true := by
  cases h : f "利用工作之便索要或者收受他人财物、刁难丧事承办人" with
  | none => simp [assess_8804e5c6d0ff_30, h]
  | some v => cases v <;> simp [assess_8804e5c6d0ff_30, h, and_assoc]
example : assess_8804e5c6d0ff_30 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_8804e5c6d0ff_30 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_8804e5c6d0ff_30 true true false (fun _ => none) = none := by decide
example : assess_8804e5c6d0ff_30 true true true (fun _ => some true) = none := by decide
example : assess_8804e5c6d0ff_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
