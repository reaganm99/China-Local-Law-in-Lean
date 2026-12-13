import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十条（节选）　人民防空主管部门审批
指定领域的行政办理机关与行为
-/
def dept_310e80837642_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审批" = some true)
theorem rule_310e80837642_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_310e80837642_10 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审批" = some true := by simp [dept_310e80837642_10]
example : dept_310e80837642_10 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_310e80837642_10 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_310e80837642_10 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_310e80837642_10 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_310e80837642_10 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十五条（节选）　林业主管部门委托
指定领域的行政办理机关与行为
-/
def dept_9a527fc6e3f4_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true ∧ action subject "委托" = some true)
theorem rule_9a527fc6e3f4_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9a527fc6e3f4_25 subject inScope competent action = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true ∧ action subject "委托" = some true := by simp [dept_9a527fc6e3f4_25]
example : dept_9a527fc6e3f4_25 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9a527fc6e3f4_25 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9a527fc6e3f4_25 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9a527fc6e3f4_25 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9a527fc6e3f4_25 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
