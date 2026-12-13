import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十三条（节选）　中医药主管部门
部门的职能领域与原文称谓
-/
def dept_d630eb2dfddc_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "中医药" "主管部门" = some true)
theorem rule_d630eb2dfddc_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d630eb2dfddc_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "中医药" "主管部门" = some true := by simp [dept_d630eb2dfddc_33]
example : dept_d630eb2dfddc_33 1 true (fun _ a f => some (a == "中医药" && f == "主管部门")) = true := by decide
example : dept_d630eb2dfddc_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d630eb2dfddc_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_d630eb2dfddc_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_5bd3ef40f0e4_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_5bd3ef40f0e4_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5bd3ef40f0e4_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_5bd3ef40f0e4_17]
example : dept_5bd3ef40f0e4_17 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_5bd3ef40f0e4_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5bd3ef40f0e4_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_5bd3ef40f0e4_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_5bd3ef40f0e4_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_5bd3ef40f0e4_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5bd3ef40f0e4_25 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_5bd3ef40f0e4_25]
example : dept_5bd3ef40f0e4_25 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_5bd3ef40f0e4_25 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5bd3ef40f0e4_25 1 true (fun _ _ _ => none) = false := by decide
example : dept_5bd3ef40f0e4_25 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_5bd3ef40f0e4_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_5bd3ef40f0e4_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5bd3ef40f0e4_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_5bd3ef40f0e4_26]
example : dept_5bd3ef40f0e4_26 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_5bd3ef40f0e4_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5bd3ef40f0e4_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_5bd3ef40f0e4_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第五十九条（节选）　电力行政主管部门
部门的职能领域与原文称谓
-/
def dept_9b38fdc929af_59 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "电力" "行政主管部门" = some true)
theorem rule_9b38fdc929af_59 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9b38fdc929af_59 subject inScope competent = true ↔ inScope = true ∧ competent subject "电力" "行政主管部门" = some true := by simp [dept_9b38fdc929af_59]
example : dept_9b38fdc929af_59 1 true (fun _ a f => some (a == "电力" && f == "行政主管部门")) = true := by decide
example : dept_9b38fdc929af_59 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9b38fdc929af_59 1 true (fun _ _ _ => none) = false := by decide
example : dept_9b38fdc929af_59 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文节选
第十六条（节选）　空中交通管理机构
部门的职能领域与原文称谓
-/
def dept_4f5cb70ea65d_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "空中交通" "管理机构" = some true)
theorem rule_4f5cb70ea65d_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4f5cb70ea65d_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "空中交通" "管理机构" = some true := by simp [dept_4f5cb70ea65d_16]
example : dept_4f5cb70ea65d_16 1 true (fun _ a f => some (a == "空中交通" && f == "管理机构")) = true := by decide
example : dept_4f5cb70ea65d_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4f5cb70ea65d_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_4f5cb70ea65d_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十二条（节选）　监狱管理机关
部门的职能领域与原文称谓
-/
def dept_c9128369c006_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "监狱" "管理机关" = some true)
theorem rule_c9128369c006_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c9128369c006_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "监狱" "管理机关" = some true := by simp [dept_c9128369c006_22]
example : dept_c9128369c006_22 1 true (fun _ a f => some (a == "监狱" && f == "管理机关")) = true := by decide
example : dept_c9128369c006_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c9128369c006_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_c9128369c006_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十条（节选）　住房城乡建设主管部门
部门的职能领域与原文称谓
-/
def dept_5bd4a108cdc1_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "住房城乡建设" "主管部门" = some true)
theorem rule_5bd4a108cdc1_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5bd4a108cdc1_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "住房城乡建设" "主管部门" = some true := by simp [dept_5bd4a108cdc1_10]
example : dept_5bd4a108cdc1_10 1 true (fun _ a f => some (a == "住房城乡建设" && f == "主管部门")) = true := by decide
example : dept_5bd4a108cdc1_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5bd4a108cdc1_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_5bd4a108cdc1_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第九十条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_01e10a361e8c_90 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_01e10a361e8c_90 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_01e10a361e8c_90 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_01e10a361e8c_90]
example : dept_01e10a361e8c_90 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_01e10a361e8c_90 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_01e10a361e8c_90 1 true (fun _ _ _ => none) = false := by decide
example : dept_01e10a361e8c_90 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
