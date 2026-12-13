import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十四条（节选）　人力资源和社会保障行政部门
部门的职能领域与原文称谓
-/
def dept_fd76a97fb452_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人力资源和社会保障" "行政部门" = some true)
theorem rule_fd76a97fb452_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fd76a97fb452_44 subject inScope competent = true ↔ inScope = true ∧ competent subject "人力资源和社会保障" "行政部门" = some true := by simp [dept_fd76a97fb452_44]
example : dept_fd76a97fb452_44 1 true (fun _ a f => some (a == "人力资源和社会保障" && f == "行政部门")) = true := by decide
example : dept_fd76a97fb452_44 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fd76a97fb452_44 1 true (fun _ _ _ => none) = false := by decide
example : dept_fd76a97fb452_44 1 false (fun _ _ _ => some true) = false := by decide

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十二条（节选）　烟草专卖行政主管部门
部门的职能领域与原文称谓
-/
def dept_0c68bfe09d54_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "烟草专卖" "行政主管部门" = some true)
theorem rule_0c68bfe09d54_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0c68bfe09d54_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "烟草专卖" "行政主管部门" = some true := by simp [dept_0c68bfe09d54_12]
example : dept_0c68bfe09d54_12 1 true (fun _ a f => some (a == "烟草专卖" && f == "行政主管部门")) = true := by decide
example : dept_0c68bfe09d54_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0c68bfe09d54_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_0c68bfe09d54_12 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
