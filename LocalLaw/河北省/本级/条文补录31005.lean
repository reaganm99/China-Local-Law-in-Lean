import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十五条（节选）　山区应当利用林草、梯田、谷坊、塘坝等水土保持工程截蓄雨水
明示应办分句的履行与缺失
-/
def assess_b1dc87ef592f_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用林草、梯田、谷坊、塘坝等水土保持工程截蓄雨水").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b1dc87ef592f_15 (s c e : Bool) (f : String → Option Bool) :
    assess_b1dc87ef592f_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用林草、梯田、谷坊、塘坝等水土保持工程截蓄雨水" = some true := by
  cases h : f "利用林草、梯田、谷坊、塘坝等水土保持工程截蓄雨水" with
  | none => simp [assess_b1dc87ef592f_15, h]
  | some v => cases v <;> simp [assess_b1dc87ef592f_15, h, and_assoc]
example : assess_b1dc87ef592f_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b1dc87ef592f_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b1dc87ef592f_15 true true false (fun _ => none) = none := by decide
example : assess_b1dc87ef592f_15 true true true (fun _ => some true) = none := by decide
example : assess_b1dc87ef592f_15 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
