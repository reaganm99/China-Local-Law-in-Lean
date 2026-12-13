import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第十四条（节选）　应当将气候可行性论证结论纳入可行性研究报告
法定作为要求与同一事项的履行状态
-/
def omission_161f3c56700e_14 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "将" "气候可行性论证结论纳入可行性研究报告").map (· == false)
  else none
theorem rule_161f3c56700e_14 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "将" "气候可行性论证结论纳入可行性研究报告" = some false) :
    omission_161f3c56700e_14 a m e r = some true := by simp [omission_161f3c56700e_14, applies, fact]
example : omission_161f3c56700e_14 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "将" && v == "气候可行性论证结论纳入可行性研究报告" then some false else none) = some true := by decide
example : omission_161f3c56700e_14 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_161f3c56700e_14 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_161f3c56700e_14 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
