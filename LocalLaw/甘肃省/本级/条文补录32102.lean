import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十六条（节选）　畜牧兽医主管部门颁发
指定领域的行政办理机关与行为
-/
def dept_d2738782f38e_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "颁发" = some true)
theorem rule_d2738782f38e_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_d2738782f38e_16 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "颁发" = some true := by simp [dept_d2738782f38e_16]
example : dept_d2738782f38e_16 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_d2738782f38e_16 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_16 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_16 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_16 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十四条（节选）　畜牧兽医主管部门备案
指定领域的行政办理机关与行为
-/
def dept_d2738782f38e_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "备案" = some true)
theorem rule_d2738782f38e_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_d2738782f38e_44 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "备案" = some true := by simp [dept_d2738782f38e_44]
example : dept_d2738782f38e_44 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_d2738782f38e_44 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_44 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_44 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_44 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十五条（节选）　畜牧兽医主管部门备案
指定领域的行政办理机关与行为
-/
def dept_d2738782f38e_45 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "备案" = some true)
theorem rule_d2738782f38e_45 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_d2738782f38e_45 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true ∧ action subject "备案" = some true := by simp [dept_d2738782f38e_45]
example : dept_d2738782f38e_45 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_d2738782f38e_45 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_45 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_45 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_d2738782f38e_45 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第二十一条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_02d3bc83e797_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_02d3bc83e797_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_02d3bc83e797_21 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_02d3bc83e797_21]
example : dept_02d3bc83e797_21 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_02d3bc83e797_21 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_02d3bc83e797_21 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_02d3bc83e797_21 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_02d3bc83e797_21 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三十三条（节选）　公安交通管理机关批准
指定领域的行政办理机关与行为
-/
def dept_2b94c47f8c63_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true)
theorem rule_2b94c47f8c63_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2b94c47f8c63_33 subject inScope competent action = true ↔ inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true := by simp [dept_2b94c47f8c63_33]
example : dept_2b94c47f8c63_33 1 true (fun _ a f => some (a == "公安交通" && f == "管理机关")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2b94c47f8c63_33 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2b94c47f8c63_33 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2b94c47f8c63_33 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2b94c47f8c63_33 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
