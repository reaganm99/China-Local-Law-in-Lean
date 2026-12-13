import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十条（节选）　鼓励单位和个人参与历史地名的研究、保护和宣传工作
明示鼓励分句的参与记录
-/
def assess_0397479e945d_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "单位和个人参与历史地名的研究、保护和宣传工作").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_0397479e945d_30 (s c e : Bool) (f : String → Option Bool) :
    assess_0397479e945d_30 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "单位和个人参与历史地名的研究、保护和宣传工作" = some true := by
  cases h : f "单位和个人参与历史地名的研究、保护和宣传工作" with
  | none => simp [assess_0397479e945d_30, h]
  | some v => cases v <;> simp [assess_0397479e945d_30, h, and_assoc]
example : assess_0397479e945d_30 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_0397479e945d_30 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_0397479e945d_30 true true false (fun _ => none) = none := by decide
example : assess_0397479e945d_30 true true true (fun _ => some true) = none := by decide
example : assess_0397479e945d_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
