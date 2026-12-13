import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_18]
example : dept_e41c11b29d9b_18 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十九条（节选）　住房和城乡建设主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "住房和城乡建设" "主管部门" = some true)
theorem rule_e41c11b29d9b_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "住房和城乡建设" "主管部门" = some true := by simp [dept_e41c11b29d9b_19]
example : dept_e41c11b29d9b_19 1 true (fun _ a f => some (a == "住房和城乡建设" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_30]
example : dept_e41c11b29d9b_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_36]
example : dept_e41c11b29d9b_36 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_37]
example : dept_e41c11b29d9b_37 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_38]
example : dept_e41c11b29d9b_38 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_e41c11b29d9b_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_e41c11b29d9b_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e41c11b29d9b_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_e41c11b29d9b_39]
example : dept_e41c11b29d9b_39 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_e41c11b29d9b_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e41c11b29d9b_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_e41c11b29d9b_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十八条（节选）　药品监督管理部门
部门的职能领域与原文称谓
-/
def dept_872ae7fb70a9_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true)
theorem rule_872ae7fb70a9_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_872ae7fb70a9_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true := by simp [dept_872ae7fb70a9_18]
example : dept_872ae7fb70a9_18 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) = true := by decide
example : dept_872ae7fb70a9_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_872ae7fb70a9_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_872ae7fb70a9_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十二条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_02f218506635_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_02f218506635_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_02f218506635_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_02f218506635_32]
example : dept_02f218506635_32 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_02f218506635_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_02f218506635_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_02f218506635_32 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
