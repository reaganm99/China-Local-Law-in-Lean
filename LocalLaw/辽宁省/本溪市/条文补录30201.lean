import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十六条（节选）　可以依法获得优先或者优惠待遇
明示选择分句的行使与保留
-/
def assess_757fea11c5aa_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法获得优先或者优惠待遇").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_757fea11c5aa_26 (s c e : Bool) (f : String → Option Bool) :
    assess_757fea11c5aa_26 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法获得优先或者优惠待遇" = some true := by
  cases h : f "依法获得优先或者优惠待遇" with
  | none => simp [assess_757fea11c5aa_26, h]
  | some v => cases v <;> simp [assess_757fea11c5aa_26, h, and_assoc]
example : assess_757fea11c5aa_26 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_757fea11c5aa_26 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_757fea11c5aa_26 true true false (fun _ => none) = none := by decide
example : assess_757fea11c5aa_26 true true true (fun _ => some true) = none := by decide
example : assess_757fea11c5aa_26 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
