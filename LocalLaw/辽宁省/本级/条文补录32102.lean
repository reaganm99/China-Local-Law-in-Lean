import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第五条（节选）　兽医主管部门
部门的职能领域与原文称谓
-/
def dept_5f807ff1a5ba_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "兽医" "主管部门" = some true)
theorem rule_5f807ff1a5ba_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5f807ff1a5ba_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "兽医" "主管部门" = some true := by simp [dept_5f807ff1a5ba_5]
example : dept_5f807ff1a5ba_5 1 true (fun _ a f => some (a == "兽医" && f == "主管部门")) = true := by decide
example : dept_5f807ff1a5ba_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5f807ff1a5ba_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_5f807ff1a5ba_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十四条（节选）　兽医主管部门
部门的职能领域与原文称谓
-/
def dept_5f807ff1a5ba_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "兽医" "主管部门" = some true)
theorem rule_5f807ff1a5ba_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5f807ff1a5ba_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "兽医" "主管部门" = some true := by simp [dept_5f807ff1a5ba_24]
example : dept_5f807ff1a5ba_24 1 true (fun _ a f => some (a == "兽医" && f == "主管部门")) = true := by decide
example : dept_5f807ff1a5ba_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5f807ff1a5ba_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_5f807ff1a5ba_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_20e410d2e192_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_20e410d2e192_3]
example : dept_20e410d2e192_3 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_20e410d2e192_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_3 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_20e410d2e192_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_20e410d2e192_12]
example : dept_20e410d2e192_12 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_20e410d2e192_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十四条（节选）　无线电管理机构
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理机构" = some true)
theorem rule_20e410d2e192_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理机构" = some true := by simp [dept_20e410d2e192_14]
example : dept_20e410d2e192_14 1 true (fun _ a f => some (a == "无线电" && f == "管理机构")) = true := by decide
example : dept_20e410d2e192_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_20e410d2e192_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_20e410d2e192_17]
example : dept_20e410d2e192_17 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_20e410d2e192_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_20e410d2e192_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_20e410d2e192_18]
example : dept_20e410d2e192_18 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_20e410d2e192_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_20e410d2e192_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_20e410d2e192_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_20e410d2e192_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_20e410d2e192_19]
example : dept_20e410d2e192_19 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_20e410d2e192_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_20e410d2e192_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_20e410d2e192_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十五条（节选）　劳动行政主管部门
部门的职能领域与原文称谓
-/
def dept_8b7aaf407bf8_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政主管部门" = some true)
theorem rule_8b7aaf407bf8_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8b7aaf407bf8_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政主管部门" = some true := by simp [dept_8b7aaf407bf8_15]
example : dept_8b7aaf407bf8_15 1 true (fun _ a f => some (a == "劳动" && f == "行政主管部门")) = true := by decide
example : dept_8b7aaf407bf8_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8b7aaf407bf8_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_8b7aaf407bf8_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十六条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_031e4642103b_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_031e4642103b_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_031e4642103b_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_031e4642103b_36]
example : dept_031e4642103b_36 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_031e4642103b_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_031e4642103b_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_031e4642103b_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十八条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_bb2b6795256d_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_bb2b6795256d_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bb2b6795256d_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_bb2b6795256d_18]
example : dept_bb2b6795256d_18 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_bb2b6795256d_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bb2b6795256d_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_bb2b6795256d_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十五条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_e67428e3329d_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_e67428e3329d_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e67428e3329d_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_e67428e3329d_15]
example : dept_e67428e3329d_15 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_e67428e3329d_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e67428e3329d_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_e67428e3329d_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_95a90ad40c50_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_95a90ad40c50_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_95a90ad40c50_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_95a90ad40c50_10]
example : dept_95a90ad40c50_10 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_95a90ad40c50_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_95a90ad40c50_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_95a90ad40c50_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十八条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_95a90ad40c50_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_95a90ad40c50_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_95a90ad40c50_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_95a90ad40c50_28]
example : dept_95a90ad40c50_28 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_95a90ad40c50_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_95a90ad40c50_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_95a90ad40c50_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十七条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_95a90ad40c50_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_95a90ad40c50_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_95a90ad40c50_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_95a90ad40c50_37]
example : dept_95a90ad40c50_37 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_95a90ad40c50_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_95a90ad40c50_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_95a90ad40c50_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十八条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_95a90ad40c50_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_95a90ad40c50_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_95a90ad40c50_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_95a90ad40c50_38]
example : dept_95a90ad40c50_38 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_95a90ad40c50_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_95a90ad40c50_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_95a90ad40c50_38 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
