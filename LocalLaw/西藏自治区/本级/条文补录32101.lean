import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_6]
example : dept_06ea8b6e57bf_6 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_7]
example : dept_06ea8b6e57bf_7 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_14]
example : dept_06ea8b6e57bf_14 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_15]
example : dept_06ea8b6e57bf_15 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_16]
example : dept_06ea8b6e57bf_16 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第二十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_20]
example : dept_06ea8b6e57bf_20 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_37]
example : dept_06ea8b6e57bf_37 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_41 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_41]
example : dept_06ea8b6e57bf_41 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_41 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_41 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_41 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第五十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06ea8b6e57bf_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06ea8b6e57bf_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06ea8b6e57bf_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06ea8b6e57bf_51]
example : dept_06ea8b6e57bf_51 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06ea8b6e57bf_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06ea8b6e57bf_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_06ea8b6e57bf_51 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十九条（节选）　劳动行政主管部门
部门的职能领域与原文称谓
-/
def dept_6dd67b2d6b66_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政主管部门" = some true)
theorem rule_6dd67b2d6b66_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6dd67b2d6b66_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政主管部门" = some true := by simp [dept_6dd67b2d6b66_29]
example : dept_6dd67b2d6b66_29 1 true (fun _ a f => some (a == "劳动" && f == "行政主管部门")) = true := by decide
example : dept_6dd67b2d6b66_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6dd67b2d6b66_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_6dd67b2d6b66_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十七条（节选）　无线电主管部门
部门的职能领域与原文称谓
-/
def dept_0bb85db506d1_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "主管部门" = some true)
theorem rule_0bb85db506d1_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0bb85db506d1_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "主管部门" = some true := by simp [dept_0bb85db506d1_37]
example : dept_0bb85db506d1_37 1 true (fun _ a f => some (a == "无线电" && f == "主管部门")) = true := by decide
example : dept_0bb85db506d1_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0bb85db506d1_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_0bb85db506d1_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十八条（节选）　无线电主管部门
部门的职能领域与原文称谓
-/
def dept_0bb85db506d1_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "主管部门" = some true)
theorem rule_0bb85db506d1_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0bb85db506d1_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "主管部门" = some true := by simp [dept_0bb85db506d1_48]
example : dept_0bb85db506d1_48 1 true (fun _ a f => some (a == "无线电" && f == "主管部门")) = true := by decide
example : dept_0bb85db506d1_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0bb85db506d1_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_0bb85db506d1_48 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十三条（节选）　地质矿产主管部门
部门的职能领域与原文称谓
-/
def dept_94352a7cabee_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "地质矿产" "主管部门" = some true)
theorem rule_94352a7cabee_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_94352a7cabee_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "地质矿产" "主管部门" = some true := by simp [dept_94352a7cabee_43]
example : dept_94352a7cabee_43 1 true (fun _ a f => some (a == "地质矿产" && f == "主管部门")) = true := by decide
example : dept_94352a7cabee_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_94352a7cabee_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_94352a7cabee_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_cd73cbb174f5_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_cd73cbb174f5_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cd73cbb174f5_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_cd73cbb174f5_3]
example : dept_cd73cbb174f5_3 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_cd73cbb174f5_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cd73cbb174f5_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_cd73cbb174f5_3 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
