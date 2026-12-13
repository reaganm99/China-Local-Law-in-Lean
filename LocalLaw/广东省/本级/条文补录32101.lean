import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第九条（节选）　体育行政部门
部门的职能领域与原文称谓
-/
def dept_0000635c91b0_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "体育" "行政部门" = some true)
theorem rule_0000635c91b0_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0000635c91b0_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "体育" "行政部门" = some true := by simp [dept_0000635c91b0_9]
example : dept_0000635c91b0_9 1 true (fun _ a f => some (a == "体育" && f == "行政部门")) = true := by decide
example : dept_0000635c91b0_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0000635c91b0_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_0000635c91b0_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五十六条（节选）　人力资源社会保障行政部门
部门的职能领域与原文称谓
-/
def dept_65bb8addd3c0_56 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人力资源社会保障" "行政部门" = some true)
theorem rule_65bb8addd3c0_56 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_65bb8addd3c0_56 subject inScope competent = true ↔ inScope = true ∧ competent subject "人力资源社会保障" "行政部门" = some true := by simp [dept_65bb8addd3c0_56]
example : dept_65bb8addd3c0_56 1 true (fun _ a f => some (a == "人力资源社会保障" && f == "行政部门")) = true := by decide
example : dept_65bb8addd3c0_56 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_65bb8addd3c0_56 1 true (fun _ _ _ => none) = false := by decide
example : dept_65bb8addd3c0_56 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第七条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_39cdaeadabad_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_39cdaeadabad_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_39cdaeadabad_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_39cdaeadabad_7]
example : dept_39cdaeadabad_7 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_39cdaeadabad_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_39cdaeadabad_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_39cdaeadabad_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_310e80837642_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_310e80837642_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_310e80837642_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_310e80837642_20]
example : dept_310e80837642_20 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_310e80837642_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_310e80837642_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_310e80837642_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_310e80837642_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_310e80837642_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_310e80837642_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_310e80837642_24]
example : dept_310e80837642_24 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_310e80837642_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_310e80837642_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_310e80837642_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三十七条（节选）　价格主管部门
部门的职能领域与原文称谓
-/
def dept_a286ee24b324_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true)
theorem rule_a286ee24b324_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a286ee24b324_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true := by simp [dept_a286ee24b324_37]
example : dept_a286ee24b324_37 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) = true := by decide
example : dept_a286ee24b324_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a286ee24b324_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_a286ee24b324_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第四十八条（节选）　科学技术主管部门
部门的职能领域与原文称谓
-/
def dept_ffc39548f648_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "科学技术" "主管部门" = some true)
theorem rule_ffc39548f648_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ffc39548f648_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "科学技术" "主管部门" = some true := by simp [dept_ffc39548f648_48]
example : dept_ffc39548f648_48 1 true (fun _ a f => some (a == "科学技术" && f == "主管部门")) = true := by decide
example : dept_ffc39548f648_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ffc39548f648_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_ffc39548f648_48 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十一条（节选）　卫生行政主管部门
部门的职能领域与原文称谓
-/
def dept_e2a7e3873933_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政主管部门" = some true)
theorem rule_e2a7e3873933_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e2a7e3873933_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政主管部门" = some true := by simp [dept_e2a7e3873933_21]
example : dept_e2a7e3873933_21 1 true (fun _ a f => some (a == "卫生" && f == "行政主管部门")) = true := by decide
example : dept_e2a7e3873933_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e2a7e3873933_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_e2a7e3873933_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十七条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_853061e5b1f4_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_853061e5b1f4_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_853061e5b1f4_57 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_853061e5b1f4_57]
example : dept_853061e5b1f4_57 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_853061e5b1f4_57 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_853061e5b1f4_57 1 true (fun _ _ _ => none) = false := by decide
example : dept_853061e5b1f4_57 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
