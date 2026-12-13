import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三十三条（节选）　药品监督管理部门备案
指定领域的行政办理机关与行为
-/
def dept_43f39eac41b4_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "备案" = some true)
theorem rule_43f39eac41b4_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_43f39eac41b4_33 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "备案" = some true := by simp [dept_43f39eac41b4_33]
example : dept_43f39eac41b4_33 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_43f39eac41b4_33 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_43f39eac41b4_33 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_43f39eac41b4_33 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_43f39eac41b4_33 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十五条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_d12e171e09d9_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_d12e171e09d9_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_d12e171e09d9_15 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_d12e171e09d9_15]
example : dept_d12e171e09d9_15 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_d12e171e09d9_15 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_d12e171e09d9_15 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_d12e171e09d9_15 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_d12e171e09d9_15 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十二条（节选）　畜牧兽医行政管理部门审核
指定领域的行政办理机关与行为
-/
def dept_7cfaf9c5b680_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政管理部门" = some true ∧ action subject "审核" = some true)
theorem rule_7cfaf9c5b680_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_7cfaf9c5b680_12 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政管理部门" = some true ∧ action subject "审核" = some true := by simp [dept_7cfaf9c5b680_12]
example : dept_7cfaf9c5b680_12 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_7cfaf9c5b680_12 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_7cfaf9c5b680_12 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_7cfaf9c5b680_12 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_7cfaf9c5b680_12 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
