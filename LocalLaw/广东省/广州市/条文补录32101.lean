import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第三十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_12a0c7c9fe66_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_12a0c7c9fe66_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_12a0c7c9fe66_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_12a0c7c9fe66_33]
example : dept_12a0c7c9fe66_33 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_12a0c7c9fe66_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_12a0c7c9fe66_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_12a0c7c9fe66_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第三十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_12a0c7c9fe66_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_12a0c7c9fe66_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_12a0c7c9fe66_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_12a0c7c9fe66_37]
example : dept_12a0c7c9fe66_37 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_12a0c7c9fe66_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_12a0c7c9fe66_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_12a0c7c9fe66_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十三条（节选）　自然资源行政主管部门
部门的职能领域与原文称谓
-/
def dept_394abda6a156_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "自然资源" "行政主管部门" = some true)
theorem rule_394abda6a156_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_394abda6a156_63 subject inScope competent = true ↔ inScope = true ∧ competent subject "自然资源" "行政主管部门" = some true := by simp [dept_394abda6a156_63]
example : dept_394abda6a156_63 1 true (fun _ a f => some (a == "自然资源" && f == "行政主管部门")) = true := by decide
example : dept_394abda6a156_63 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_394abda6a156_63 1 true (fun _ _ _ => none) = false := by decide
example : dept_394abda6a156_63 1 false (fun _ _ _ => some true) = false := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第四十六条（节选）　邮政管理部门
部门的职能领域与原文称谓
-/
def dept_66dcc5a3f5d9_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "邮政" "管理部门" = some true)
theorem rule_66dcc5a3f5d9_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_66dcc5a3f5d9_46 subject inScope competent = true ↔ inScope = true ∧ competent subject "邮政" "管理部门" = some true := by simp [dept_66dcc5a3f5d9_46]
example : dept_66dcc5a3f5d9_46 1 true (fun _ a f => some (a == "邮政" && f == "管理部门")) = true := by decide
example : dept_66dcc5a3f5d9_46 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_66dcc5a3f5d9_46 1 true (fun _ _ _ => none) = false := by decide
example : dept_66dcc5a3f5d9_46 1 false (fun _ _ _ => some true) = false := by decide

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十二条（节选）　科学技术行政主管部门
部门的职能领域与原文称谓
-/
def dept_4b067e99f7ea_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "科学技术" "行政主管部门" = some true)
theorem rule_4b067e99f7ea_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4b067e99f7ea_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "科学技术" "行政主管部门" = some true := by simp [dept_4b067e99f7ea_22]
example : dept_4b067e99f7ea_22 1 true (fun _ a f => some (a == "科学技术" && f == "行政主管部门")) = true := by decide
example : dept_4b067e99f7ea_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4b067e99f7ea_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_4b067e99f7ea_22 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
