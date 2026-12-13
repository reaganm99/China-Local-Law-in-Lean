import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第二十四条（节选）　中医药主管部门认定
指定领域的行政办理机关与行为
-/
def dept_4702428dd60a_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "中医药" "主管部门" = some true ∧ action subject "认定" = some true)
theorem rule_4702428dd60a_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_4702428dd60a_24 subject inScope competent action = true ↔ inScope = true ∧ competent subject "中医药" "主管部门" = some true ∧ action subject "认定" = some true := by simp [dept_4702428dd60a_24]
example : dept_4702428dd60a_24 1 true (fun _ a f => some (a == "中医药" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_4702428dd60a_24 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_4702428dd60a_24 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_4702428dd60a_24 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_4702428dd60a_24 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第二十一条（节选）　渔业行政主管部门指定
指定领域的行政办理机关与行为
-/
def dept_b1f26de35566_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true ∧ action subject "指定" = some true)
theorem rule_b1f26de35566_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_b1f26de35566_21 subject inScope competent action = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true ∧ action subject "指定" = some true := by simp [dept_b1f26de35566_21]
example : dept_b1f26de35566_21 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_b1f26de35566_21 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_b1f26de35566_21 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_b1f26de35566_21 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_b1f26de35566_21 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
