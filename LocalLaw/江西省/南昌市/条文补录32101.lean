import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《南昌市人民防空设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
原文节选
第十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06cb26760f12_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06cb26760f12_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06cb26760f12_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06cb26760f12_17]
example : dept_06cb26760f12_17 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06cb26760f12_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06cb26760f12_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_06cb26760f12_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《南昌市人民防空设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
原文节选
第十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_06cb26760f12_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_06cb26760f12_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_06cb26760f12_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_06cb26760f12_18]
example : dept_06cb26760f12_18 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_06cb26760f12_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_06cb26760f12_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_06cb26760f12_18 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
