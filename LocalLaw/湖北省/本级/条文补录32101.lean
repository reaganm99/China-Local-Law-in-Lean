import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十六条（节选）　房地产管理部门
部门的职能领域与原文称谓
-/
def dept_bed2130fce79_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "房地产" "管理部门" = some true)
theorem rule_bed2130fce79_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bed2130fce79_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "房地产" "管理部门" = some true := by simp [dept_bed2130fce79_16]
example : dept_bed2130fce79_16 1 true (fun _ a f => some (a == "房地产" && f == "管理部门")) = true := by decide
example : dept_bed2130fce79_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bed2130fce79_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_bed2130fce79_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十八条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_fdfd2162f3a1_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_fdfd2162f3a1_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fdfd2162f3a1_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_fdfd2162f3a1_18]
example : dept_fdfd2162f3a1_18 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_fdfd2162f3a1_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fdfd2162f3a1_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_fdfd2162f3a1_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_fdfd2162f3a1_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_fdfd2162f3a1_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fdfd2162f3a1_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_fdfd2162f3a1_29]
example : dept_fdfd2162f3a1_29 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_fdfd2162f3a1_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fdfd2162f3a1_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_fdfd2162f3a1_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_fdfd2162f3a1_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_fdfd2162f3a1_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fdfd2162f3a1_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_fdfd2162f3a1_30]
example : dept_fdfd2162f3a1_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_fdfd2162f3a1_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fdfd2162f3a1_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_fdfd2162f3a1_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十二条（节选）　发展和改革主管部门
部门的职能领域与原文称谓
-/
def dept_34a2ba448c9c_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "发展和改革" "主管部门" = some true)
theorem rule_34a2ba448c9c_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_34a2ba448c9c_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "发展和改革" "主管部门" = some true := by simp [dept_34a2ba448c9c_32]
example : dept_34a2ba448c9c_32 1 true (fun _ a f => some (a == "发展和改革" && f == "主管部门")) = true := by decide
example : dept_34a2ba448c9c_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_34a2ba448c9c_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_34a2ba448c9c_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第六条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_464f23542bda_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_464f23542bda_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_464f23542bda_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_464f23542bda_6]
example : dept_464f23542bda_6 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_464f23542bda_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_464f23542bda_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_464f23542bda_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十二条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_464f23542bda_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_464f23542bda_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_464f23542bda_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_464f23542bda_12]
example : dept_464f23542bda_12 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_464f23542bda_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_464f23542bda_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_464f23542bda_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十四条（节选）　建设行政主管部门
部门的职能领域与原文称谓
-/
def dept_6f4ef5f0be3e_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政主管部门" = some true)
theorem rule_6f4ef5f0be3e_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6f4ef5f0be3e_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "建设" "行政主管部门" = some true := by simp [dept_6f4ef5f0be3e_34]
example : dept_6f4ef5f0be3e_34 1 true (fun _ a f => some (a == "建设" && f == "行政主管部门")) = true := by decide
example : dept_6f4ef5f0be3e_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6f4ef5f0be3e_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_6f4ef5f0be3e_34 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第六十七条（节选）　住房和城乡建设主管部门
部门的职能领域与原文称谓
-/
def dept_0292a1a33743_67 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "住房和城乡建设" "主管部门" = some true)
theorem rule_0292a1a33743_67 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0292a1a33743_67 subject inScope competent = true ↔ inScope = true ∧ competent subject "住房和城乡建设" "主管部门" = some true := by simp [dept_0292a1a33743_67]
example : dept_0292a1a33743_67 1 true (fun _ a f => some (a == "住房和城乡建设" && f == "主管部门")) = true := by decide
example : dept_0292a1a33743_67 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0292a1a33743_67 1 true (fun _ _ _ => none) = false := by decide
example : dept_0292a1a33743_67 1 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十一条（节选）　畜牧兽医行政主管部门
部门的职能领域与原文称谓
-/
def dept_84aaa05e14de_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true)
theorem rule_84aaa05e14de_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_84aaa05e14de_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true := by simp [dept_84aaa05e14de_21]
example : dept_84aaa05e14de_21 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政主管部门")) = true := by decide
example : dept_84aaa05e14de_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_84aaa05e14de_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_84aaa05e14de_21 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
