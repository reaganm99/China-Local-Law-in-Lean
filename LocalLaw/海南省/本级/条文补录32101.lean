import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第十一条（节选）　劳动保障行政部门
部门的职能领域与原文称谓
-/
def dept_5222498be841_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动保障" "行政部门" = some true)
theorem rule_5222498be841_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5222498be841_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动保障" "行政部门" = some true := by simp [dept_5222498be841_11]
example : dept_5222498be841_11 1 true (fun _ a f => some (a == "劳动保障" && f == "行政部门")) = true := by decide
example : dept_5222498be841_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5222498be841_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_5222498be841_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十三条（节选）　生态环境主管部门
部门的职能领域与原文称谓
-/
def dept_85a1932dad39_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "生态环境" "主管部门" = some true)
theorem rule_85a1932dad39_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_85a1932dad39_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "生态环境" "主管部门" = some true := by simp [dept_85a1932dad39_13]
example : dept_85a1932dad39_13 1 true (fun _ a f => some (a == "生态环境" && f == "主管部门")) = true := by decide
example : dept_85a1932dad39_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_85a1932dad39_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_85a1932dad39_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十五条（节选）　空中交通管理机构
部门的职能领域与原文称谓
-/
def dept_6023e6f6b01e_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "空中交通" "管理机构" = some true)
theorem rule_6023e6f6b01e_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6023e6f6b01e_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "空中交通" "管理机构" = some true := by simp [dept_6023e6f6b01e_15]
example : dept_6023e6f6b01e_15 1 true (fun _ a f => some (a == "空中交通" && f == "管理机构")) = true := by decide
example : dept_6023e6f6b01e_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6023e6f6b01e_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_6023e6f6b01e_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十三条（节选）　教育行政管理部门
部门的职能领域与原文称谓
-/
def dept_40bead4a1e9c_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政管理部门" = some true)
theorem rule_40bead4a1e9c_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_40bead4a1e9c_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政管理部门" = some true := by simp [dept_40bead4a1e9c_13]
example : dept_40bead4a1e9c_13 1 true (fun _ a f => some (a == "教育" && f == "行政管理部门")) = true := by decide
example : dept_40bead4a1e9c_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_40bead4a1e9c_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_40bead4a1e9c_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第二十八条（节选）　教育行政主管部门
部门的职能领域与原文称谓
-/
def dept_a51a2802384c_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政主管部门" = some true)
theorem rule_a51a2802384c_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a51a2802384c_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政主管部门" = some true := by simp [dept_a51a2802384c_28]
example : dept_a51a2802384c_28 1 true (fun _ a f => some (a == "教育" && f == "行政主管部门")) = true := by decide
example : dept_a51a2802384c_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a51a2802384c_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_a51a2802384c_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_a51a2802384c_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_a51a2802384c_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a51a2802384c_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_a51a2802384c_30]
example : dept_a51a2802384c_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_a51a2802384c_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a51a2802384c_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_a51a2802384c_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十七条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_e83476478a4d_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_e83476478a4d_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e83476478a4d_47 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_e83476478a4d_47]
example : dept_e83476478a4d_47 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_e83476478a4d_47 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e83476478a4d_47 1 true (fun _ _ _ => none) = false := by decide
example : dept_e83476478a4d_47 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_3a76c6a7c110_2 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_3a76c6a7c110_2 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3a76c6a7c110_2 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_3a76c6a7c110_2]
example : dept_3a76c6a7c110_2 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_3a76c6a7c110_2 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3a76c6a7c110_2 1 true (fun _ _ _ => none) = false := by decide
example : dept_3a76c6a7c110_2 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十三条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_3a76c6a7c110_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_3a76c6a7c110_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3a76c6a7c110_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_3a76c6a7c110_13]
example : dept_3a76c6a7c110_13 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_3a76c6a7c110_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3a76c6a7c110_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_3a76c6a7c110_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十五条（节选）　林业主管部门
部门的职能领域与原文称谓
-/
def dept_8e65e8c1b75f_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true)
theorem rule_8e65e8c1b75f_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8e65e8c1b75f_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true := by simp [dept_8e65e8c1b75f_15]
example : dept_8e65e8c1b75f_15 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) = true := by decide
example : dept_8e65e8c1b75f_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8e65e8c1b75f_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_8e65e8c1b75f_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第八条（节选）　海事管理机构
部门的职能领域与原文称谓
-/
def dept_b4a055744cc3_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "海事" "管理机构" = some true)
theorem rule_b4a055744cc3_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b4a055744cc3_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "海事" "管理机构" = some true := by simp [dept_b4a055744cc3_8]
example : dept_b4a055744cc3_8 1 true (fun _ a f => some (a == "海事" && f == "管理机构")) = true := by decide
example : dept_b4a055744cc3_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b4a055744cc3_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_b4a055744cc3_8 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
