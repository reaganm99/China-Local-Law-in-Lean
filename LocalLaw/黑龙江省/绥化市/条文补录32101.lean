import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十三条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_3b7ebb80b7b3_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_3b7ebb80b7b3_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3b7ebb80b7b3_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_3b7ebb80b7b3_13]
example : dept_3b7ebb80b7b3_13 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_3b7ebb80b7b3_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3b7ebb80b7b3_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_3b7ebb80b7b3_13 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
