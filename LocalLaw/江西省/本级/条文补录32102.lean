import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十六条（节选）　退役军人事务主管部门审核批准
指定领域的行政办理机关与行为
-/
def dept_4fc0fa2ae057_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true ∧ action subject "审核批准" = some true)
theorem rule_4fc0fa2ae057_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_4fc0fa2ae057_16 subject inScope competent action = true ↔ inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true ∧ action subject "审核批准" = some true := by simp [dept_4fc0fa2ae057_16]
example : dept_4fc0fa2ae057_16 1 true (fun _ a f => some (a == "退役军人事务" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_4fc0fa2ae057_16 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_16 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_16 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_16 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十九条（节选）　退役军人事务主管部门审核
指定领域的行政办理机关与行为
-/
def dept_4fc0fa2ae057_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true ∧ action subject "审核" = some true)
theorem rule_4fc0fa2ae057_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_4fc0fa2ae057_19 subject inScope competent action = true ↔ inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true ∧ action subject "审核" = some true := by simp [dept_4fc0fa2ae057_19]
example : dept_4fc0fa2ae057_19 1 true (fun _ a f => some (a == "退役军人事务" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_4fc0fa2ae057_19 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_19 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_19 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_4fc0fa2ae057_19 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十一条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_313f0374b5f5_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_313f0374b5f5_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_313f0374b5f5_11 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_313f0374b5f5_11]
example : dept_313f0374b5f5_11 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_313f0374b5f5_11 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_11 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_11 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_11 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十三条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_313f0374b5f5_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_313f0374b5f5_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_313f0374b5f5_23 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_313f0374b5f5_23]
example : dept_313f0374b5f5_23 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_313f0374b5f5_23 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_23 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_23 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_313f0374b5f5_23 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十六条（节选）　卫生健康主管部门指定
指定领域的行政办理机关与行为
-/
def dept_4cf6228e3d8f_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true ∧ action subject "指定" = some true)
theorem rule_4cf6228e3d8f_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_4cf6228e3d8f_26 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true ∧ action subject "指定" = some true := by simp [dept_4cf6228e3d8f_26]
example : dept_4cf6228e3d8f_26 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_4cf6228e3d8f_26 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_4cf6228e3d8f_26 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_4cf6228e3d8f_26 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_4cf6228e3d8f_26 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
