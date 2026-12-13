import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十二条（节选）　平安建设主管机关
部门的职能领域与原文称谓
-/
def dept_1de8a7f27c28_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "平安建设" "主管机关" = some true)
theorem rule_1de8a7f27c28_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1de8a7f27c28_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "平安建设" "主管机关" = some true := by simp [dept_1de8a7f27c28_12]
example : dept_1de8a7f27c28_12 1 true (fun _ a f => some (a == "平安建设" && f == "主管机关")) = true := by decide
example : dept_1de8a7f27c28_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1de8a7f27c28_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_1de8a7f27c28_12 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
