import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第三十九条（节选）　公路管理机构应当加强路政监督检查
明示应办分句的履行与缺失
-/
def assess_f40cfcc2e551_39 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "加强路政监督检查").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_f40cfcc2e551_39 (s c e : Bool) (f : String → Option Bool) :
    assess_f40cfcc2e551_39 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "加强路政监督检查" = some true := by
  cases h : f "加强路政监督检查" with
  | none => simp [assess_f40cfcc2e551_39, h]
  | some v => cases v <;> simp [assess_f40cfcc2e551_39, h, and_assoc]
example : assess_f40cfcc2e551_39 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_f40cfcc2e551_39 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_f40cfcc2e551_39 true true false (fun _ => none) = none := by decide
example : assess_f40cfcc2e551_39 true true true (fun _ => some true) = none := by decide
example : assess_f40cfcc2e551_39 true false false (fun _ => some true) = none := by decide

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三十条（节选）　鼓励金融机构和金融组织开展金融交流与合作
明示鼓励分句的参与记录
-/
def assess_c7aa265ed432_30 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "金融机构和金融组织开展金融交流与合作").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_c7aa265ed432_30 (s c e : Bool) (f : String → Option Bool) :
    assess_c7aa265ed432_30 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "金融机构和金融组织开展金融交流与合作" = some true := by
  cases h : f "金融机构和金融组织开展金融交流与合作" with
  | none => simp [assess_c7aa265ed432_30, h]
  | some v => cases v <;> simp [assess_c7aa265ed432_30, h, and_assoc]
example : assess_c7aa265ed432_30 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_c7aa265ed432_30 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_c7aa265ed432_30 true true false (fun _ => none) = none := by decide
example : assess_c7aa265ed432_30 true true true (fun _ => some true) = none := by decide
example : assess_c7aa265ed432_30 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
