import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十一条（节选）　农牧行政管理部门
部门的职能领域与原文称谓
-/
def dept_1a5f89e11c3b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农牧" "行政管理部门" = some true)
theorem rule_1a5f89e11c3b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1a5f89e11c3b_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "农牧" "行政管理部门" = some true := by simp [dept_1a5f89e11c3b_21]
example : dept_1a5f89e11c3b_21 1 true (fun _ a f => some (a == "农牧" && f == "行政管理部门")) = true := by decide
example : dept_1a5f89e11c3b_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1a5f89e11c3b_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_1a5f89e11c3b_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十四条（节选）　卫生行政管理部门
部门的职能领域与原文称谓
-/
def dept_1a5f89e11c3b_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政管理部门" = some true)
theorem rule_1a5f89e11c3b_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1a5f89e11c3b_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政管理部门" = some true := by simp [dept_1a5f89e11c3b_24]
example : dept_1a5f89e11c3b_24 1 true (fun _ a f => some (a == "卫生" && f == "行政管理部门")) = true := by decide
example : dept_1a5f89e11c3b_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1a5f89e11c3b_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_1a5f89e11c3b_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十六条（节选）　农牧行政管理部门
部门的职能领域与原文称谓
-/
def dept_1a5f89e11c3b_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农牧" "行政管理部门" = some true)
theorem rule_1a5f89e11c3b_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1a5f89e11c3b_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "农牧" "行政管理部门" = some true := by simp [dept_1a5f89e11c3b_26]
example : dept_1a5f89e11c3b_26 1 true (fun _ a f => some (a == "农牧" && f == "行政管理部门")) = true := by decide
example : dept_1a5f89e11c3b_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1a5f89e11c3b_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_1a5f89e11c3b_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_68c14068fbf3_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_68c14068fbf3_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_68c14068fbf3_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_68c14068fbf3_19]
example : dept_68c14068fbf3_19 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_68c14068fbf3_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_68c14068fbf3_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_68c14068fbf3_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十四条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_68c14068fbf3_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_68c14068fbf3_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_68c14068fbf3_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_68c14068fbf3_24]
example : dept_68c14068fbf3_24 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_68c14068fbf3_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_68c14068fbf3_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_68c14068fbf3_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十二条（节选）　渔业行政主管部门
部门的职能领域与原文称谓
-/
def dept_a0f29f0a6fec_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true)
theorem rule_a0f29f0a6fec_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a0f29f0a6fec_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true := by simp [dept_a0f29f0a6fec_32]
example : dept_a0f29f0a6fec_32 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) = true := by decide
example : dept_a0f29f0a6fec_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a0f29f0a6fec_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_a0f29f0a6fec_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十六条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_cb302f924219_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_cb302f924219_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cb302f924219_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_cb302f924219_26]
example : dept_cb302f924219_26 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_cb302f924219_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cb302f924219_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_cb302f924219_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第十条（节选）　民族事务行政主管部门
部门的职能领域与原文称谓
-/
def dept_f4a70640f0d7_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "民族事务" "行政主管部门" = some true)
theorem rule_f4a70640f0d7_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f4a70640f0d7_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "民族事务" "行政主管部门" = some true := by simp [dept_f4a70640f0d7_10]
example : dept_f4a70640f0d7_10 1 true (fun _ a f => some (a == "民族事务" && f == "行政主管部门")) = true := by decide
example : dept_f4a70640f0d7_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f4a70640f0d7_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_f4a70640f0d7_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三十条（节选）　反洗钱主管部门
部门的职能领域与原文称谓
-/
def dept_dc3f6704bba5_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "主管部门" = some true)
theorem rule_dc3f6704bba5_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_dc3f6704bba5_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "主管部门" = some true := by simp [dept_dc3f6704bba5_30]
example : dept_dc3f6704bba5_30 1 true (fun _ a f => some (a == "反洗钱" && f == "主管部门")) = true := by decide
example : dept_dc3f6704bba5_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_dc3f6704bba5_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_dc3f6704bba5_30 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
