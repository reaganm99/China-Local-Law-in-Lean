import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第二十七条（节选）　人民防空主管部门审查批准
指定领域的行政办理机关与行为
-/
def dept_2dcc2e042df1_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审查批准" = some true)
theorem rule_2dcc2e042df1_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_2dcc2e042df1_27 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审查批准" = some true := by simp [dept_2dcc2e042df1_27]
example : dept_2dcc2e042df1_27 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_2dcc2e042df1_27 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_2dcc2e042df1_27 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_2dcc2e042df1_27 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_2dcc2e042df1_27 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十一条（节选）　价格主管部门认定
指定领域的行政办理机关与行为
-/
def dept_888be99381b8_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true ∧ action subject "认定" = some true)
theorem rule_888be99381b8_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_888be99381b8_21 subject inScope competent action = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true ∧ action subject "认定" = some true := by simp [dept_888be99381b8_21]
example : dept_888be99381b8_21 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_888be99381b8_21 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_888be99381b8_21 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_888be99381b8_21 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_888be99381b8_21 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
