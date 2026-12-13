import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十条（节选）　可以与物业服务人协商
可选择行为与授权范围核对
-/
def optionBranch_4ff48313a194_50 (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("与", "物业服务人协商"))
theorem rule_4ff48313a194_50 (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_4ff48313a194_50 a m h p = false := by simp [optionBranch_4ff48313a194_50, unknown]
example : optionBranch_4ff48313a194_50 2 5 (fun _ _ => some true) (fun _ _ => ("与", "物业服务人协商")) = true := by decide
example : optionBranch_4ff48313a194_50 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("与", "物业服务人协商")) = false := by decide
example : optionBranch_4ff48313a194_50 2 5 (fun _ _ => some true) (fun _ _ => ("与", "")) = false := by decide

end LocalLaw.Supplement
