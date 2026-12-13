import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第十四条（节选）　教育行政部门指定
指定领域的行政办理机关与行为
-/
def dept_259f87002f4f_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true ∧ action subject "指定" = some true)
theorem rule_259f87002f4f_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_259f87002f4f_14 subject inScope competent action = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true ∧ action subject "指定" = some true := by simp [dept_259f87002f4f_14]
example : dept_259f87002f4f_14 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_259f87002f4f_14 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_259f87002f4f_14 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_259f87002f4f_14 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_259f87002f4f_14 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十八条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_ff7f1656ee46_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_ff7f1656ee46_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_ff7f1656ee46_28 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_ff7f1656ee46_28]
example : dept_ff7f1656ee46_28 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_ff7f1656ee46_28 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_ff7f1656ee46_28 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_ff7f1656ee46_28 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_ff7f1656ee46_28 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十五条（节选）　公安机关交通管理部门同意
指定领域的行政办理机关与行为
-/
def dept_f8d99323e4e3_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true ∧ action subject "同意" = some true)
theorem rule_f8d99323e4e3_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_f8d99323e4e3_55 subject inScope competent action = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true ∧ action subject "同意" = some true := by simp [dept_f8d99323e4e3_55]
example : dept_f8d99323e4e3_55 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_f8d99323e4e3_55 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_f8d99323e4e3_55 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_f8d99323e4e3_55 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_f8d99323e4e3_55 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十二条（节选）　建设行政主管部门批准
指定领域的行政办理机关与行为
-/
def dept_6f95209abc2d_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_6f95209abc2d_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_6f95209abc2d_32 subject inScope competent action = true ↔ inScope = true ∧ competent subject "建设" "行政主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_6f95209abc2d_32]
example : dept_6f95209abc2d_32 1 true (fun _ a f => some (a == "建设" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_6f95209abc2d_32 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_6f95209abc2d_32 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_6f95209abc2d_32 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_6f95209abc2d_32 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
