import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第二十五条（节选）　药品监督管理部门备案
指定领域的行政办理机关与行为
-/
def dept_2856aecad94c_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "备案" = some true)
theorem rule_2856aecad94c_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2856aecad94c_25 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "备案" = some true := by simp [dept_2856aecad94c_25]
example : dept_2856aecad94c_25 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2856aecad94c_25 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2856aecad94c_25 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2856aecad94c_25 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2856aecad94c_25 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十二条（节选）　公安交通管理机关批准
指定领域的行政办理机关与行为
-/
def dept_78c568db1442_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true)
theorem rule_78c568db1442_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_78c568db1442_32 subject inScope competent action = true ↔ inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true := by simp [dept_78c568db1442_32]
example : dept_78c568db1442_32 1 true (fun _ a f => some (a == "公安交通" && f == "管理机关")) (fun i _ => some (i == 1)) = true := by decide
example : dept_78c568db1442_32 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_78c568db1442_32 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_78c568db1442_32 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_78c568db1442_32 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
