import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_ff7f1656ee46_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_ff7f1656ee46_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ff7f1656ee46_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_ff7f1656ee46_21]
example : dept_ff7f1656ee46_21 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_ff7f1656ee46_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ff7f1656ee46_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_ff7f1656ee46_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十七条（节选）　无线电管理机构
部门的职能领域与原文称谓
-/
def dept_ff7f1656ee46_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理机构" = some true)
theorem rule_ff7f1656ee46_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ff7f1656ee46_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理机构" = some true := by simp [dept_ff7f1656ee46_27]
example : dept_ff7f1656ee46_27 1 true (fun _ a f => some (a == "无线电" && f == "管理机构")) = true := by decide
example : dept_ff7f1656ee46_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ff7f1656ee46_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_ff7f1656ee46_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十六条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_ff7f1656ee46_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_ff7f1656ee46_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ff7f1656ee46_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_ff7f1656ee46_36]
example : dept_ff7f1656ee46_36 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_ff7f1656ee46_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ff7f1656ee46_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_ff7f1656ee46_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_ff7f1656ee46_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_ff7f1656ee46_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ff7f1656ee46_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_ff7f1656ee46_39]
example : dept_ff7f1656ee46_39 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_ff7f1656ee46_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ff7f1656ee46_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_ff7f1656ee46_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十一条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_be091daf549b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_be091daf549b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_be091daf549b_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_be091daf549b_21]
example : dept_be091daf549b_21 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_be091daf549b_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_be091daf549b_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_be091daf549b_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第十九条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_35c975c35eb8_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_35c975c35eb8_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_35c975c35eb8_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_35c975c35eb8_19]
example : dept_35c975c35eb8_19 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_35c975c35eb8_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_35c975c35eb8_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_35c975c35eb8_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十四条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_f5adfa62d31a_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_f5adfa62d31a_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f5adfa62d31a_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_f5adfa62d31a_24]
example : dept_f5adfa62d31a_24 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_f5adfa62d31a_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f5adfa62d31a_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_f5adfa62d31a_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五十一条（节选）　交通主管部门
部门的职能领域与原文称谓
-/
def dept_f7c97ebb36e0_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通" "主管部门" = some true)
theorem rule_f7c97ebb36e0_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f7c97ebb36e0_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通" "主管部门" = some true := by simp [dept_f7c97ebb36e0_51]
example : dept_f7c97ebb36e0_51 1 true (fun _ a f => some (a == "交通" && f == "主管部门")) = true := by decide
example : dept_f7c97ebb36e0_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f7c97ebb36e0_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_f7c97ebb36e0_51 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
