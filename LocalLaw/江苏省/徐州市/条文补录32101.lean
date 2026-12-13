import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_c6581baf50d3_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_c6581baf50d3_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c6581baf50d3_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_c6581baf50d3_20]
example : dept_c6581baf50d3_20 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_c6581baf50d3_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c6581baf50d3_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_c6581baf50d3_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第三十九条（节选）　环境卫生行政主管部门
部门的职能领域与原文称谓
-/
def dept_17f102269b67_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "环境卫生" "行政主管部门" = some true)
theorem rule_17f102269b67_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_17f102269b67_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "环境卫生" "行政主管部门" = some true := by simp [dept_17f102269b67_39]
example : dept_17f102269b67_39 1 true (fun _ a f => some (a == "环境卫生" && f == "行政主管部门")) = true := by decide
example : dept_17f102269b67_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_17f102269b67_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_17f102269b67_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第五十条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_66676db82969_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_66676db82969_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_66676db82969_50 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_66676db82969_50]
example : dept_66676db82969_50 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_66676db82969_50 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_66676db82969_50 1 true (fun _ _ _ => none) = false := by decide
example : dept_66676db82969_50 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
