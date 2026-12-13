import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十一条（节选）　禁止农灌退水入河
禁止性分句的行为核对
-/
def assess_347b81e41c5a_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "农灌退水入河").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_347b81e41c5a_21 (s c e : Bool) (f : String → Option Bool) :
    assess_347b81e41c5a_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "农灌退水入河" = some true := by
  cases h : f "农灌退水入河" with
  | none => simp [assess_347b81e41c5a_21, h]
  | some v => cases v <;> simp [assess_347b81e41c5a_21, h, and_assoc]
example : assess_347b81e41c5a_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_347b81e41c5a_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_347b81e41c5a_21 true true false (fun _ => none) = none := by decide
example : assess_347b81e41c5a_21 true true true (fun _ => some true) = none := by decide
example : assess_347b81e41c5a_21 true false false (fun _ => some true) = none := by decide

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十三条（节选）　不得排入排水管网或者违法倾倒、排放
明示禁止分句的触发与排除
-/
def assess_e3b261dde8e6_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "排入排水管网或者违法倾倒、排放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_e3b261dde8e6_33 (s c e : Bool) (f : String → Option Bool) :
    assess_e3b261dde8e6_33 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "排入排水管网或者违法倾倒、排放" = some true := by
  cases h : f "排入排水管网或者违法倾倒、排放" with
  | none => simp [assess_e3b261dde8e6_33, h]
  | some v => cases v <;> simp [assess_e3b261dde8e6_33, h, and_assoc]
example : assess_e3b261dde8e6_33 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_e3b261dde8e6_33 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_e3b261dde8e6_33 true true false (fun _ => none) = none := by decide
example : assess_e3b261dde8e6_33 true true true (fun _ => some true) = none := by decide
example : assess_e3b261dde8e6_33 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
