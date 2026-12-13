import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十九条（节选）　选民有权罢免自己选出的代表
明示权利分句的行使与保留
-/
def assess_2cc02d9c2927_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "罢免自己选出的代表").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_2cc02d9c2927_39 (s c e : Bool) (f : String → Option Bool) :
    assess_2cc02d9c2927_39 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "罢免自己选出的代表" = some true := by
  cases h : f "罢免自己选出的代表" with
  | none => simp [assess_2cc02d9c2927_39, h]
  | some v => cases v <;> simp [assess_2cc02d9c2927_39, h, and_assoc]
example : assess_2cc02d9c2927_39 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_2cc02d9c2927_39 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_2cc02d9c2927_39 true true false (fun _ => none) = none := by decide
example : assess_2cc02d9c2927_39 true true true (fun _ => some true) = none := by decide
example : assess_2cc02d9c2927_39 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
