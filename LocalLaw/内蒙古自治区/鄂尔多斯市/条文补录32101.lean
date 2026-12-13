import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十一条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_acf0f3999ed2_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_acf0f3999ed2_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_acf0f3999ed2_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_acf0f3999ed2_51]
example : dept_acf0f3999ed2_51 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_acf0f3999ed2_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_acf0f3999ed2_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_acf0f3999ed2_51 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
