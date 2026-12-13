import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_13]
example : dept_46bc5766f329_13 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_22]
example : dept_46bc5766f329_22 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_26]
example : dept_46bc5766f329_26 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_28]
example : dept_46bc5766f329_28 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_29]
example : dept_46bc5766f329_29 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第四十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_46bc5766f329_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_46bc5766f329_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_46bc5766f329_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_46bc5766f329_40]
example : dept_46bc5766f329_40 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_46bc5766f329_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_46bc5766f329_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_46bc5766f329_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十一条（节选）　海洋主管部门
部门的职能领域与原文称谓
-/
def dept_33235bf33820_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "海洋" "主管部门" = some true)
theorem rule_33235bf33820_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_33235bf33820_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "海洋" "主管部门" = some true := by simp [dept_33235bf33820_11]
example : dept_33235bf33820_11 1 true (fun _ a f => some (a == "海洋" && f == "主管部门")) = true := by decide
example : dept_33235bf33820_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_33235bf33820_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_33235bf33820_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十六条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_2ae4e0e4396f_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_2ae4e0e4396f_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2ae4e0e4396f_46 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_2ae4e0e4396f_46]
example : dept_2ae4e0e4396f_46 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_2ae4e0e4396f_46 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2ae4e0e4396f_46 1 true (fun _ _ _ => none) = false := by decide
example : dept_2ae4e0e4396f_46 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十九条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_80f6237fcd7d_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_80f6237fcd7d_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_80f6237fcd7d_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_80f6237fcd7d_19]
example : dept_80f6237fcd7d_19 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_80f6237fcd7d_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_80f6237fcd7d_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_80f6237fcd7d_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十七条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_a940fc36abe8_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_a940fc36abe8_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a940fc36abe8_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_a940fc36abe8_37]
example : dept_a940fc36abe8_37 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_a940fc36abe8_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a940fc36abe8_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_a940fc36abe8_37 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
