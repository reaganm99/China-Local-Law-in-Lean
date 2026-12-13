import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第五条（节选）　卫生行政部门指定
指定领域的行政办理机关与行为
-/
def dept_2393661c19f3_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "指定" = some true)
theorem rule_2393661c19f3_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2393661c19f3_5 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "指定" = some true := by simp [dept_2393661c19f3_5]
example : dept_2393661c19f3_5 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2393661c19f3_5 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2393661c19f3_5 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2393661c19f3_5 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2393661c19f3_5 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十三条（节选）　生态环境主管部门批准
指定领域的行政办理机关与行为
-/
def dept_b2882868ba6d_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "生态环境" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_b2882868ba6d_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_b2882868ba6d_13 subject inScope competent action = true ↔ inScope = true ∧ competent subject "生态环境" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_b2882868ba6d_13]
example : dept_b2882868ba6d_13 1 true (fun _ a f => some (a == "生态环境" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_b2882868ba6d_13 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_b2882868ba6d_13 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_b2882868ba6d_13 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_b2882868ba6d_13 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
