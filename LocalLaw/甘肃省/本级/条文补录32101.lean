import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_d2738782f38e_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_d2738782f38e_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d2738782f38e_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_d2738782f38e_4]
example : dept_d2738782f38e_4 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_d2738782f38e_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d2738782f38e_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_d2738782f38e_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十二条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_d2738782f38e_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_d2738782f38e_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d2738782f38e_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_d2738782f38e_22]
example : dept_d2738782f38e_22 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_d2738782f38e_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d2738782f38e_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_d2738782f38e_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十七条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_d2738782f38e_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_d2738782f38e_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d2738782f38e_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_d2738782f38e_27]
example : dept_d2738782f38e_27 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_d2738782f38e_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d2738782f38e_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_d2738782f38e_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十六条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_d2738782f38e_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_d2738782f38e_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d2738782f38e_46 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_d2738782f38e_46]
example : dept_d2738782f38e_46 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_d2738782f38e_46 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d2738782f38e_46 1 true (fun _ _ _ => none) = false := by decide
example : dept_d2738782f38e_46 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十八条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_d2738782f38e_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_d2738782f38e_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d2738782f38e_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_d2738782f38e_48]
example : dept_d2738782f38e_48 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_d2738782f38e_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d2738782f38e_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_d2738782f38e_48 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_02d3bc83e797_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_02d3bc83e797_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_02d3bc83e797_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_02d3bc83e797_3]
example : dept_02d3bc83e797_3 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_02d3bc83e797_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_02d3bc83e797_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_02d3bc83e797_3 1 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十四条（节选）　生态环境主管部门
部门的职能领域与原文称谓
-/
def dept_45366ff3a45e_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "生态环境" "主管部门" = some true)
theorem rule_45366ff3a45e_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_45366ff3a45e_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "生态环境" "主管部门" = some true := by simp [dept_45366ff3a45e_24]
example : dept_45366ff3a45e_24 1 true (fun _ a f => some (a == "生态环境" && f == "主管部门")) = true := by decide
example : dept_45366ff3a45e_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_45366ff3a45e_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_45366ff3a45e_24 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
