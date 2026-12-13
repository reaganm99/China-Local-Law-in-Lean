import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十八条（节选）　可以采取招标、拍卖、公开协商等其他方式承包
可选择行为与授权范围核对
-/
def optionBranch_a225ee1f527c_18 (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("采取", "招标、拍卖、公开协商等其他方式承包"))
theorem rule_a225ee1f527c_18 (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_a225ee1f527c_18 a m h p = false := by simp [optionBranch_a225ee1f527c_18, unknown]
example : optionBranch_a225ee1f527c_18 2 5 (fun _ _ => some true) (fun _ _ => ("采取", "招标、拍卖、公开协商等其他方式承包")) = true := by decide
example : optionBranch_a225ee1f527c_18 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("采取", "招标、拍卖、公开协商等其他方式承包")) = false := by decide
example : optionBranch_a225ee1f527c_18 2 5 (fun _ _ => some true) (fun _ _ => ("采取", "")) = false := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十一条（节选）　可以根据情况部分或者全部免予承担违约责任
可选择行为与授权范围核对
-/
def optionBranch_4d9ebb1a4ac5_31 (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("根据", "情况部分或者全部免予承担违约责任"))
theorem rule_4d9ebb1a4ac5_31 (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_4d9ebb1a4ac5_31 a m h p = false := by simp [optionBranch_4d9ebb1a4ac5_31, unknown]
example : optionBranch_4d9ebb1a4ac5_31 2 5 (fun _ _ => some true) (fun _ _ => ("根据", "情况部分或者全部免予承担违约责任")) = true := by decide
example : optionBranch_4d9ebb1a4ac5_31 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("根据", "情况部分或者全部免予承担违约责任")) = false := by decide
example : optionBranch_4d9ebb1a4ac5_31 2 5 (fun _ _ => some true) (fun _ _ => ("根据", "")) = false := by decide

end LocalLaw.Supplement
