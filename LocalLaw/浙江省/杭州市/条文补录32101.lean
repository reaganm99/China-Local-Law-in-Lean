import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十六条（节选）　城市绿化行政主管部门
部门的职能领域与原文称谓
-/
def dept_1b4dd39acc1e_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市绿化" "行政主管部门" = some true)
theorem rule_1b4dd39acc1e_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1b4dd39acc1e_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市绿化" "行政主管部门" = some true := by simp [dept_1b4dd39acc1e_26]
example : dept_1b4dd39acc1e_26 1 true (fun _ a f => some (a == "城市绿化" && f == "行政主管部门")) = true := by decide
example : dept_1b4dd39acc1e_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1b4dd39acc1e_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_1b4dd39acc1e_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十三条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_903ecd00d8eb_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_903ecd00d8eb_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_903ecd00d8eb_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_903ecd00d8eb_23]
example : dept_903ecd00d8eb_23 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_903ecd00d8eb_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_903ecd00d8eb_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_903ecd00d8eb_23 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
