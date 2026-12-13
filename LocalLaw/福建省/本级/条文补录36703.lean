import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十一条（节选）　可以在旅游市场准入、旅游服务贸易、合作开发特色旅游资源等方面制定实施特殊政策
可选择行为与授权范围核对
-/
def optionBranch_50df47bf24e8_51 (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("在", "旅游市场准入、旅游服务贸易、合作开发特色旅游资源等方面制定实施特殊政策"))
theorem rule_50df47bf24e8_51 (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_50df47bf24e8_51 a m h p = false := by simp [optionBranch_50df47bf24e8_51, unknown]
example : optionBranch_50df47bf24e8_51 2 5 (fun _ _ => some true) (fun _ _ => ("在", "旅游市场准入、旅游服务贸易、合作开发特色旅游资源等方面制定实施特殊政策")) = true := by decide
example : optionBranch_50df47bf24e8_51 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("在", "旅游市场准入、旅游服务贸易、合作开发特色旅游资源等方面制定实施特殊政策")) = false := by decide
example : optionBranch_50df47bf24e8_51 2 5 (fun _ _ => some true) (fun _ _ => ("在", "")) = false := by decide

end LocalLaw.Supplement
