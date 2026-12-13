import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十条（节选）　卫生行政部门许可
指定领域的行政办理机关与行为
-/
def dept_9d360930a176_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "许可" = some true)
theorem rule_9d360930a176_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9d360930a176_10 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "许可" = some true := by simp [dept_9d360930a176_10]
example : dept_9d360930a176_10 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9d360930a176_10 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_10 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_10 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_10 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十七条（节选）　卫生行政部门审批
指定领域的行政办理机关与行为
-/
def dept_9d360930a176_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "审批" = some true)
theorem rule_9d360930a176_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9d360930a176_17 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "审批" = some true := by simp [dept_9d360930a176_17]
example : dept_9d360930a176_17 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9d360930a176_17 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_17 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_17 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d360930a176_17 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十条（节选）　建设行政部门核发
指定领域的行政办理机关与行为
-/
def dept_c96271d04ce1_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政部门" = some true ∧ action subject "核发" = some true)
theorem rule_c96271d04ce1_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_c96271d04ce1_20 subject inScope competent action = true ↔ inScope = true ∧ competent subject "建设" "行政部门" = some true ∧ action subject "核发" = some true := by simp [dept_c96271d04ce1_20]
example : dept_c96271d04ce1_20 1 true (fun _ a f => some (a == "建设" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_c96271d04ce1_20 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_c96271d04ce1_20 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_c96271d04ce1_20 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_c96271d04ce1_20 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
