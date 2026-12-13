import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第八条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_de36b2fe3259_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_de36b2fe3259_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_de36b2fe3259_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_de36b2fe3259_8]
example : dept_de36b2fe3259_8 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_de36b2fe3259_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_de36b2fe3259_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_de36b2fe3259_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十六条（节选）　城乡规划行政主管部门
部门的职能领域与原文称谓
-/
def dept_e74110da441e_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城乡规划" "行政主管部门" = some true)
theorem rule_e74110da441e_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e74110da441e_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "城乡规划" "行政主管部门" = some true := by simp [dept_e74110da441e_26]
example : dept_e74110da441e_26 1 true (fun _ a f => some (a == "城乡规划" && f == "行政主管部门")) = true := by decide
example : dept_e74110da441e_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e74110da441e_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_e74110da441e_26 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
