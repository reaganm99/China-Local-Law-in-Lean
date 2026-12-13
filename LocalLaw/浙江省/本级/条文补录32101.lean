import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c32c259efb03_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c32c259efb03_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c32c259efb03_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c32c259efb03_13]
example : dept_c32c259efb03_13 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c32c259efb03_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c32c259efb03_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_c32c259efb03_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c32c259efb03_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c32c259efb03_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c32c259efb03_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c32c259efb03_14]
example : dept_c32c259efb03_14 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c32c259efb03_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c32c259efb03_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_c32c259efb03_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第二十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c32c259efb03_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c32c259efb03_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c32c259efb03_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c32c259efb03_29]
example : dept_c32c259efb03_29 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c32c259efb03_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c32c259efb03_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_c32c259efb03_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c32c259efb03_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c32c259efb03_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c32c259efb03_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c32c259efb03_30]
example : dept_c32c259efb03_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c32c259efb03_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c32c259efb03_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_c32c259efb03_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第三十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c32c259efb03_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c32c259efb03_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c32c259efb03_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c32c259efb03_34]
example : dept_c32c259efb03_34 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c32c259efb03_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c32c259efb03_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_c32c259efb03_34 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第五十六条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_8466f6c8c5a3_56 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_8466f6c8c5a3_56 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8466f6c8c5a3_56 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_8466f6c8c5a3_56]
example : dept_8466f6c8c5a3_56 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_8466f6c8c5a3_56 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8466f6c8c5a3_56 1 true (fun _ _ _ => none) = false := by decide
example : dept_8466f6c8c5a3_56 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十八条（节选）　建设行政主管部门
部门的职能领域与原文称谓
-/
def dept_f1f575bc8621_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政主管部门" = some true)
theorem rule_f1f575bc8621_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f1f575bc8621_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "建设" "行政主管部门" = some true := by simp [dept_f1f575bc8621_38]
example : dept_f1f575bc8621_38 1 true (fun _ a f => some (a == "建设" && f == "行政主管部门")) = true := by decide
example : dept_f1f575bc8621_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f1f575bc8621_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_f1f575bc8621_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十二条（节选）　渔业行政主管部门
部门的职能领域与原文称谓
-/
def dept_1ff1733f35b3_62 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true)
theorem rule_1ff1733f35b3_62 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ff1733f35b3_62 subject inScope competent = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true := by simp [dept_1ff1733f35b3_62]
example : dept_1ff1733f35b3_62 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) = true := by decide
example : dept_1ff1733f35b3_62 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ff1733f35b3_62 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ff1733f35b3_62 1 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_c27d52a2c860_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_c27d52a2c860_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c27d52a2c860_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_c27d52a2c860_40]
example : dept_c27d52a2c860_40 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_c27d52a2c860_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c27d52a2c860_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_c27d52a2c860_40 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
