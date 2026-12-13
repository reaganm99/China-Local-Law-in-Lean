import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十四条（节选）　水行政主管部门
部门的职能领域与原文称谓
-/
def dept_ae05c865e4a8_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "水" "行政主管部门" = some true)
theorem rule_ae05c865e4a8_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ae05c865e4a8_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "水" "行政主管部门" = some true := by simp [dept_ae05c865e4a8_24]
example : dept_ae05c865e4a8_24 1 true (fun _ a f => some (a == "水" && f == "行政主管部门")) = true := by decide
example : dept_ae05c865e4a8_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ae05c865e4a8_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_ae05c865e4a8_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第五十八条（节选）　城市管理部门
部门的职能领域与原文称谓
-/
def dept_1ea097c8c981_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市" "管理部门" = some true)
theorem rule_1ea097c8c981_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ea097c8c981_58 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市" "管理部门" = some true := by simp [dept_1ea097c8c981_58]
example : dept_1ea097c8c981_58 1 true (fun _ a f => some (a == "城市" && f == "管理部门")) = true := by decide
example : dept_1ea097c8c981_58 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ea097c8c981_58 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ea097c8c981_58 1 false (fun _ _ _ => some true) = false := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十五条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_725e4391ea74_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_725e4391ea74_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_725e4391ea74_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_725e4391ea74_15]
example : dept_725e4391ea74_15 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_725e4391ea74_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_725e4391ea74_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_725e4391ea74_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第六十五条（节选）　旅游主管部门
部门的职能领域与原文称谓
-/
def dept_14146639e4df_65 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "旅游" "主管部门" = some true)
theorem rule_14146639e4df_65 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_14146639e4df_65 subject inScope competent = true ↔ inScope = true ∧ competent subject "旅游" "主管部门" = some true := by simp [dept_14146639e4df_65]
example : dept_14146639e4df_65 1 true (fun _ a f => some (a == "旅游" && f == "主管部门")) = true := by decide
example : dept_14146639e4df_65 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_14146639e4df_65 1 true (fun _ _ _ => none) = false := by decide
example : dept_14146639e4df_65 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
