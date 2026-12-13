import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第八条（节选）　不得删改、复制或者挪作他用
明示禁止分句的触发与排除
-/
def assess_bad9d2312979_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "删改、复制或者挪作他用").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_bad9d2312979_8 (s c e : Bool) (f : String → Option Bool) :
    assess_bad9d2312979_8 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "删改、复制或者挪作他用" = some true := by
  cases h : f "删改、复制或者挪作他用" with
  | none => simp [assess_bad9d2312979_8, h]
  | some v => cases v <;> simp [assess_bad9d2312979_8, h, and_assoc]
example : assess_bad9d2312979_8 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_bad9d2312979_8 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_bad9d2312979_8 true true false (fun _ => none) = none := by decide
example : assess_bad9d2312979_8 true true true (fun _ => some true) = none := by decide
example : assess_bad9d2312979_8 true false false (fun _ => some true) = none := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十四条（节选）　不得随意丢弃
明示禁止分句的触发与排除
-/
def assess_ee8c05b55d4d_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "随意丢弃").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ee8c05b55d4d_34 (s c e : Bool) (f : String → Option Bool) :
    assess_ee8c05b55d4d_34 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "随意丢弃" = some true := by
  cases h : f "随意丢弃" with
  | none => simp [assess_ee8c05b55d4d_34, h]
  | some v => cases v <;> simp [assess_ee8c05b55d4d_34, h, and_assoc]
example : assess_ee8c05b55d4d_34 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ee8c05b55d4d_34 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ee8c05b55d4d_34 true true false (fun _ => none) = none := by decide
example : assess_ee8c05b55d4d_34 true true true (fun _ => some true) = none := by decide
example : assess_ee8c05b55d4d_34 true false false (fun _ => some true) = none := by decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十一条（节选）　禁止排入排水管道或者直接排入水体
禁止性分句的行为核对
-/
def assess_709a0cf85ff7_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "排入排水管道或者直接排入水体").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_709a0cf85ff7_31 (s c e : Bool) (f : String → Option Bool) :
    assess_709a0cf85ff7_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "排入排水管道或者直接排入水体" = some true := by
  cases h : f "排入排水管道或者直接排入水体" with
  | none => simp [assess_709a0cf85ff7_31, h]
  | some v => cases v <;> simp [assess_709a0cf85ff7_31, h, and_assoc]
example : assess_709a0cf85ff7_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_709a0cf85ff7_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_709a0cf85ff7_31 true true false (fun _ => none) = none := by decide
example : assess_709a0cf85ff7_31 true true true (fun _ => some true) = none := by decide
example : assess_709a0cf85ff7_31 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
