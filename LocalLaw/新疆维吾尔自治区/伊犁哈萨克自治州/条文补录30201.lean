import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第八条（节选）　应当给予适当的经济补偿
明示应办分句的履行与缺失
-/
def assess_9a4910c22a0c_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予适当的经济补偿").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9a4910c22a0c_8 (s c e : Bool) (f : String → Option Bool) :
    assess_9a4910c22a0c_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予适当的经济补偿" = some true := by
  cases h : f "给予适当的经济补偿" with
  | none => simp [assess_9a4910c22a0c_8, h]
  | some v => cases v <;> simp [assess_9a4910c22a0c_8, h, and_assoc]
example : assess_9a4910c22a0c_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9a4910c22a0c_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9a4910c22a0c_8 true true false (fun _ => none) = none := by decide
example : assess_9a4910c22a0c_8 true true true (fun _ => some true) = none := by decide
example : assess_9a4910c22a0c_8 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
