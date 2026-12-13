import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十一条（节选）　可以提请由负责矛盾纠纷多元化解的领导机构或者有权处理的主管机关办理
可选择行为与授权范围核对
-/
def optionBranch_5c30ecbae853_11 (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("提请", "由负责矛盾纠纷多元化解的领导机构或者有权处理的主管机关办理"))
theorem rule_5c30ecbae853_11 (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_5c30ecbae853_11 a m h p = false := by simp [optionBranch_5c30ecbae853_11, unknown]
example : optionBranch_5c30ecbae853_11 2 5 (fun _ _ => some true) (fun _ _ => ("提请", "由负责矛盾纠纷多元化解的领导机构或者有权处理的主管机关办理")) = true := by decide
example : optionBranch_5c30ecbae853_11 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("提请", "由负责矛盾纠纷多元化解的领导机构或者有权处理的主管机关办理")) = false := by decide
example : optionBranch_5c30ecbae853_11 2 5 (fun _ _ => some true) (fun _ _ => ("提请", "")) = false := by decide

end LocalLaw.Supplement
