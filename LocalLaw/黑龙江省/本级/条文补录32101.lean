import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十四条（节选）　交通主管部门
部门的职能领域与原文称谓
-/
def dept_847340ced319_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通" "主管部门" = some true)
theorem rule_847340ced319_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_847340ced319_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通" "主管部门" = some true := by simp [dept_847340ced319_24]
example : dept_847340ced319_24 1 true (fun _ a f => some (a == "交通" && f == "主管部门")) = true := by decide
example : dept_847340ced319_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_847340ced319_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_847340ced319_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十七条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_847340ced319_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_847340ced319_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_847340ced319_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_847340ced319_27]
example : dept_847340ced319_27 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_847340ced319_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_847340ced319_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_847340ced319_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十三条（节选）　广播电视主管部门
部门的职能领域与原文称谓
-/
def dept_1f71c0aa5ab6_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "广播电视" "主管部门" = some true)
theorem rule_1f71c0aa5ab6_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1f71c0aa5ab6_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "广播电视" "主管部门" = some true := by simp [dept_1f71c0aa5ab6_33]
example : dept_1f71c0aa5ab6_33 1 true (fun _ a f => some (a == "广播电视" && f == "主管部门")) = true := by decide
example : dept_1f71c0aa5ab6_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1f71c0aa5ab6_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_1f71c0aa5ab6_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十八条（节选）　畜牧行政管理部门
部门的职能领域与原文称谓
-/
def dept_0256bb63654b_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧" "行政管理部门" = some true)
theorem rule_0256bb63654b_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0256bb63654b_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧" "行政管理部门" = some true := by simp [dept_0256bb63654b_48]
example : dept_0256bb63654b_48 1 true (fun _ a f => some (a == "畜牧" && f == "行政管理部门")) = true := by decide
example : dept_0256bb63654b_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0256bb63654b_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_0256bb63654b_48 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_93bd5f27463b_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_93bd5f27463b_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_93bd5f27463b_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_93bd5f27463b_17]
example : dept_93bd5f27463b_17 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_93bd5f27463b_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_93bd5f27463b_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_93bd5f27463b_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第二十一条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_93bd5f27463b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_93bd5f27463b_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_93bd5f27463b_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_93bd5f27463b_21]
example : dept_93bd5f27463b_21 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_93bd5f27463b_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_93bd5f27463b_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_93bd5f27463b_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第二十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_93bd5f27463b_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_93bd5f27463b_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_93bd5f27463b_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_93bd5f27463b_26]
example : dept_93bd5f27463b_26 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_93bd5f27463b_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_93bd5f27463b_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_93bd5f27463b_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第二十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_93bd5f27463b_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_93bd5f27463b_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_93bd5f27463b_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_93bd5f27463b_27]
example : dept_93bd5f27463b_27 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_93bd5f27463b_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_93bd5f27463b_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_93bd5f27463b_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十三条（节选）　卫生和计划生育行政部门
部门的职能领域与原文称谓
-/
def dept_ba49bb382bdf_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生和计划生育" "行政部门" = some true)
theorem rule_ba49bb382bdf_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ba49bb382bdf_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生和计划生育" "行政部门" = some true := by simp [dept_ba49bb382bdf_33]
example : dept_ba49bb382bdf_33 1 true (fun _ a f => some (a == "卫生和计划生育" && f == "行政部门")) = true := by decide
example : dept_ba49bb382bdf_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ba49bb382bdf_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_ba49bb382bdf_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十四条（节选）　环境保护行政部门
部门的职能领域与原文称谓
-/
def dept_ba49bb382bdf_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "环境保护" "行政部门" = some true)
theorem rule_ba49bb382bdf_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ba49bb382bdf_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "环境保护" "行政部门" = some true := by simp [dept_ba49bb382bdf_34]
example : dept_ba49bb382bdf_34 1 true (fun _ a f => some (a == "环境保护" && f == "行政部门")) = true := by decide
example : dept_ba49bb382bdf_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ba49bb382bdf_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_ba49bb382bdf_34 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第五条（节选）　文物管理机构
部门的职能领域与原文称谓
-/
def dept_68dcd8146f67_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文物" "管理机构" = some true)
theorem rule_68dcd8146f67_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_68dcd8146f67_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "文物" "管理机构" = some true := by simp [dept_68dcd8146f67_5]
example : dept_68dcd8146f67_5 1 true (fun _ a f => some (a == "文物" && f == "管理机构")) = true := by decide
example : dept_68dcd8146f67_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_68dcd8146f67_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_68dcd8146f67_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第六条（节选）　卫生和计划生育行政部门
部门的职能领域与原文称谓
-/
def dept_2faecfb8e650_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生和计划生育" "行政部门" = some true)
theorem rule_2faecfb8e650_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2faecfb8e650_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生和计划生育" "行政部门" = some true := by simp [dept_2faecfb8e650_6]
example : dept_2faecfb8e650_6 1 true (fun _ a f => some (a == "卫生和计划生育" && f == "行政部门")) = true := by decide
example : dept_2faecfb8e650_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2faecfb8e650_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_2faecfb8e650_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十八条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_d3f68cd1e21b_128 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_d3f68cd1e21b_128 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d3f68cd1e21b_128 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_d3f68cd1e21b_128]
example : dept_d3f68cd1e21b_128 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_d3f68cd1e21b_128 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d3f68cd1e21b_128 1 true (fun _ _ _ => none) = false := by decide
example : dept_d3f68cd1e21b_128 1 false (fun _ _ _ => some true) = false := by decide

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第三条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_baa0f220def7_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_baa0f220def7_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_baa0f220def7_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_baa0f220def7_3]
example : dept_baa0f220def7_3 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_baa0f220def7_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_baa0f220def7_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_baa0f220def7_3 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
