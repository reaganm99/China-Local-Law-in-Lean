import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十九条（节选）　规划主管部门
部门的职能领域与原文称谓
-/
def dept_25e98c4a04dc_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "规划" "主管部门" = some true)
theorem rule_25e98c4a04dc_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_25e98c4a04dc_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "规划" "主管部门" = some true := by simp [dept_25e98c4a04dc_39]
example : dept_25e98c4a04dc_39 1 true (fun _ a f => some (a == "规划" && f == "主管部门")) = true := by decide
example : dept_25e98c4a04dc_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_25e98c4a04dc_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_25e98c4a04dc_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十四条（节选）　烟草专卖行政主管部门
部门的职能领域与原文称谓
-/
def dept_ccabcc784b16_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "烟草专卖" "行政主管部门" = some true)
theorem rule_ccabcc784b16_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ccabcc784b16_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "烟草专卖" "行政主管部门" = some true := by simp [dept_ccabcc784b16_24]
example : dept_ccabcc784b16_24 1 true (fun _ a f => some (a == "烟草专卖" && f == "行政主管部门")) = true := by decide
example : dept_ccabcc784b16_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ccabcc784b16_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_ccabcc784b16_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四十二条（节选）　公安交通管理部门
部门的职能领域与原文称谓
-/
def dept_2a90d6335968_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理部门" = some true)
theorem rule_2a90d6335968_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2a90d6335968_42 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安交通" "管理部门" = some true := by simp [dept_2a90d6335968_42]
example : dept_2a90d6335968_42 1 true (fun _ a f => some (a == "公安交通" && f == "管理部门")) = true := by decide
example : dept_2a90d6335968_42 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2a90d6335968_42 1 true (fun _ _ _ => none) = false := by decide
example : dept_2a90d6335968_42 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
