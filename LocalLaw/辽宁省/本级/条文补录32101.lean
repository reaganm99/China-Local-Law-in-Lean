import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十八条（节选）　畜牧兽医行政主管部门同意
指定领域的行政办理机关与行为
-/
def dept_dd716b4fb974_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "同意" = some true)
theorem rule_dd716b4fb974_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_dd716b4fb974_18 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "同意" = some true := by simp [dept_dd716b4fb974_18]
example : dept_dd716b4fb974_18 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_dd716b4fb974_18 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_18 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_18 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_18 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十九条（节选）　畜牧兽医行政主管部门指定
指定领域的行政办理机关与行为
-/
def dept_dd716b4fb974_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "指定" = some true)
theorem rule_dd716b4fb974_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_dd716b4fb974_19 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "指定" = some true := by simp [dept_dd716b4fb974_19]
example : dept_dd716b4fb974_19 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_dd716b4fb974_19 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_19 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_19 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_dd716b4fb974_19 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十一条（节选）　兽医主管部门指定
指定领域的行政办理机关与行为
-/
def dept_5f807ff1a5ba_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "兽医" "主管部门" = some true ∧ action subject "指定" = some true)
theorem rule_5f807ff1a5ba_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_5f807ff1a5ba_11 subject inScope competent action = true ↔ inScope = true ∧ competent subject "兽医" "主管部门" = some true ∧ action subject "指定" = some true := by simp [dept_5f807ff1a5ba_11]
example : dept_5f807ff1a5ba_11 1 true (fun _ a f => some (a == "兽医" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_5f807ff1a5ba_11 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_5f807ff1a5ba_11 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_5f807ff1a5ba_11 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_5f807ff1a5ba_11 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
