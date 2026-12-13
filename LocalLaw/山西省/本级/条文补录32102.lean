import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十三条（节选）　人民防空行政主管部门备案
指定领域的行政办理机关与行为
-/
def dept_eee1ab8ac9ee_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true ∧ action subject "备案" = some true)
theorem rule_eee1ab8ac9ee_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_eee1ab8ac9ee_13 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true ∧ action subject "备案" = some true := by simp [dept_eee1ab8ac9ee_13]
example : dept_eee1ab8ac9ee_13 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_eee1ab8ac9ee_13 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_eee1ab8ac9ee_13 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_eee1ab8ac9ee_13 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_eee1ab8ac9ee_13 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十六条（节选）　公安机关交通管理部门批准
指定领域的行政办理机关与行为
-/
def dept_c877cf91a0ca_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true ∧ action subject "批准" = some true)
theorem rule_c877cf91a0ca_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_c877cf91a0ca_36 subject inScope competent action = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true ∧ action subject "批准" = some true := by simp [dept_c877cf91a0ca_36]
example : dept_c877cf91a0ca_36 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_c877cf91a0ca_36 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_c877cf91a0ca_36 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_c877cf91a0ca_36 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_c877cf91a0ca_36 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
