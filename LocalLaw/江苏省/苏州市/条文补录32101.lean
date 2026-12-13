import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十七条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_730129860432_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_730129860432_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_730129860432_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_730129860432_27]
example : dept_730129860432_27 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_730129860432_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_730129860432_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_730129860432_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十六条（节选）　海事管理机构
部门的职能领域与原文称谓
-/
def dept_633b3e8c3d07_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "海事" "管理机构" = some true)
theorem rule_633b3e8c3d07_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_633b3e8c3d07_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "海事" "管理机构" = some true := by simp [dept_633b3e8c3d07_36]
example : dept_633b3e8c3d07_36 1 true (fun _ a f => some (a == "海事" && f == "管理机构")) = true := by decide
example : dept_633b3e8c3d07_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_633b3e8c3d07_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_633b3e8c3d07_36 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
