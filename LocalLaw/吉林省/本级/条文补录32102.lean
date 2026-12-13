import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十三条（节选）　人民防空主管部门审批
指定领域的行政办理机关与行为
-/
def dept_1ad0fbf75278_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审批" = some true)
theorem rule_1ad0fbf75278_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_1ad0fbf75278_13 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审批" = some true := by simp [dept_1ad0fbf75278_13]
example : dept_1ad0fbf75278_13 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_1ad0fbf75278_13 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_13 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_13 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_13 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十七条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_1ad0fbf75278_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_1ad0fbf75278_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_1ad0fbf75278_17 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_1ad0fbf75278_17]
example : dept_1ad0fbf75278_17 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_1ad0fbf75278_17 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_17 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_17 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_1ad0fbf75278_17 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四条（节选）　农业农村主管部门验收
指定领域的行政办理机关与行为
-/
def dept_788e56ce49a4_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true ∧ action subject "验收" = some true)
theorem rule_788e56ce49a4_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_788e56ce49a4_4 subject inScope competent action = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true ∧ action subject "验收" = some true := by simp [dept_788e56ce49a4_4]
example : dept_788e56ce49a4_4 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_788e56ce49a4_4 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_788e56ce49a4_4 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_788e56ce49a4_4 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_788e56ce49a4_4 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第九条（节选）　药品监督管理部门核准
指定领域的行政办理机关与行为
-/
def dept_2ec210b2fe84_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "核准" = some true)
theorem rule_2ec210b2fe84_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2ec210b2fe84_9 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "核准" = some true := by simp [dept_2ec210b2fe84_9]
example : dept_2ec210b2fe84_9 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2ec210b2fe84_9 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_9 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_9 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_9 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第四十一条（节选）　药品监督管理部门认定
指定领域的行政办理机关与行为
-/
def dept_2ec210b2fe84_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "认定" = some true)
theorem rule_2ec210b2fe84_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2ec210b2fe84_41 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "认定" = some true := by simp [dept_2ec210b2fe84_41]
example : dept_2ec210b2fe84_41 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2ec210b2fe84_41 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_41 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_41 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2ec210b2fe84_41 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
