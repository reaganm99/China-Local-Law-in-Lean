import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十二条（节选）　林业和草原主管部门
部门的职能领域与原文称谓
-/
def dept_53829ec33b70_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "主管部门" = some true)
theorem rule_53829ec33b70_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_53829ec33b70_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "主管部门" = some true := by simp [dept_53829ec33b70_22]
example : dept_53829ec33b70_22 1 true (fun _ a f => some (a == "林业和草原" && f == "主管部门")) = true := by decide
example : dept_53829ec33b70_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_53829ec33b70_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_53829ec33b70_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_a0f76a8a81c4_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_a0f76a8a81c4_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a0f76a8a81c4_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_a0f76a8a81c4_6]
example : dept_a0f76a8a81c4_6 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_a0f76a8a81c4_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a0f76a8a81c4_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_a0f76a8a81c4_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_a0f76a8a81c4_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_a0f76a8a81c4_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a0f76a8a81c4_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_a0f76a8a81c4_21]
example : dept_a0f76a8a81c4_21 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_a0f76a8a81c4_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a0f76a8a81c4_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_a0f76a8a81c4_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十一条（节选）　水行政主管部门
部门的职能领域与原文称谓
-/
def dept_2d3df403292f_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "水" "行政主管部门" = some true)
theorem rule_2d3df403292f_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2d3df403292f_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "水" "行政主管部门" = some true := by simp [dept_2d3df403292f_21]
example : dept_2d3df403292f_21 1 true (fun _ a f => some (a == "水" && f == "行政主管部门")) = true := by decide
example : dept_2d3df403292f_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2d3df403292f_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_2d3df403292f_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十二条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_a614a187900b_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_a614a187900b_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a614a187900b_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_a614a187900b_12]
example : dept_a614a187900b_12 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_a614a187900b_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a614a187900b_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_a614a187900b_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十八条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_a614a187900b_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_a614a187900b_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a614a187900b_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_a614a187900b_18]
example : dept_a614a187900b_18 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_a614a187900b_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a614a187900b_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_a614a187900b_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_028a31227bda_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_028a31227bda_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_028a31227bda_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_028a31227bda_13]
example : dept_028a31227bda_13 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_028a31227bda_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_028a31227bda_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_028a31227bda_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_028a31227bda_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_028a31227bda_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_028a31227bda_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_028a31227bda_15]
example : dept_028a31227bda_15 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_028a31227bda_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_028a31227bda_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_028a31227bda_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_028a31227bda_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_028a31227bda_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_028a31227bda_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_028a31227bda_23]
example : dept_028a31227bda_23 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_028a31227bda_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_028a31227bda_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_028a31227bda_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二十八条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_028a31227bda_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_028a31227bda_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_028a31227bda_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_028a31227bda_28]
example : dept_028a31227bda_28 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_028a31227bda_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_028a31227bda_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_028a31227bda_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十三条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_78aeaaba71f9_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_78aeaaba71f9_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_78aeaaba71f9_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_78aeaaba71f9_13]
example : dept_78aeaaba71f9_13 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_78aeaaba71f9_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_78aeaaba71f9_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_78aeaaba71f9_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十五条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_e832468b6ebf_65 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_e832468b6ebf_65 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e832468b6ebf_65 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_e832468b6ebf_65]
example : dept_e832468b6ebf_65 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_e832468b6ebf_65 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e832468b6ebf_65 1 true (fun _ _ _ => none) = false := by decide
example : dept_e832468b6ebf_65 1 false (fun _ _ _ => some true) = false := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十四条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_f605177db084_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_f605177db084_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f605177db084_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_f605177db084_24]
example : dept_f605177db084_24 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_f605177db084_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f605177db084_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_f605177db084_24 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
