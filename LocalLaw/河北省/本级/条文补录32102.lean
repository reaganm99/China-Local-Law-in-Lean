import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十五条（节选）　药品监督管理部门批准
指定领域的行政办理机关与行为
-/
def dept_d4b8ae194634_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true)
theorem rule_d4b8ae194634_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_d4b8ae194634_25 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true := by simp [dept_d4b8ae194634_25]
example : dept_d4b8ae194634_25 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_d4b8ae194634_25 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_d4b8ae194634_25 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_d4b8ae194634_25 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_d4b8ae194634_25 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十四条（节选）　人民防空主管部门同意
指定领域的行政办理机关与行为
-/
def dept_a0f76a8a81c4_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "同意" = some true)
theorem rule_a0f76a8a81c4_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_a0f76a8a81c4_14 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "同意" = some true := by simp [dept_a0f76a8a81c4_14]
example : dept_a0f76a8a81c4_14 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_a0f76a8a81c4_14 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_14 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_14 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_14 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十五条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_a0f76a8a81c4_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_a0f76a8a81c4_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_a0f76a8a81c4_15 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_a0f76a8a81c4_15]
example : dept_a0f76a8a81c4_15 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_a0f76a8a81c4_15 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_15 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_15 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_a0f76a8a81c4_15 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十五条（节选）　城乡规划主管部门审查
指定领域的行政办理机关与行为
-/
def dept_0713ee63705a_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城乡规划" "主管部门" = some true ∧ action subject "审查" = some true)
theorem rule_0713ee63705a_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_0713ee63705a_55 subject inScope competent action = true ↔ inScope = true ∧ competent subject "城乡规划" "主管部门" = some true ∧ action subject "审查" = some true := by simp [dept_0713ee63705a_55]
example : dept_0713ee63705a_55 1 true (fun _ a f => some (a == "城乡规划" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_0713ee63705a_55 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_0713ee63705a_55 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_0713ee63705a_55 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_0713ee63705a_55 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
