import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十条（节选）　畜牧兽医行政主管部门备案
指定领域的行政办理机关与行为
-/
def dept_501be4bbe817_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "备案" = some true)
theorem rule_501be4bbe817_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_501be4bbe817_10 subject inScope competent action = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政主管部门" = some true ∧ action subject "备案" = some true := by simp [dept_501be4bbe817_10]
example : dept_501be4bbe817_10 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_501be4bbe817_10 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_501be4bbe817_10 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_501be4bbe817_10 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_501be4bbe817_10 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十二条（节选）　人民防空主管部门登记
指定领域的行政办理机关与行为
-/
def dept_5696afbbb09f_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "登记" = some true)
theorem rule_5696afbbb09f_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_5696afbbb09f_22 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "登记" = some true := by simp [dept_5696afbbb09f_22]
example : dept_5696afbbb09f_22 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_5696afbbb09f_22 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_5696afbbb09f_22 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_5696afbbb09f_22 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_5696afbbb09f_22 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十七条（节选）　公安交通管理机关批准
指定领域的行政办理机关与行为
-/
def dept_3afcb192b6e7_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true)
theorem rule_3afcb192b6e7_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_3afcb192b6e7_27 subject inScope competent action = true ↔ inScope = true ∧ competent subject "公安交通" "管理机关" = some true ∧ action subject "批准" = some true := by simp [dept_3afcb192b6e7_27]
example : dept_3afcb192b6e7_27 1 true (fun _ a f => some (a == "公安交通" && f == "管理机关")) (fun i _ => some (i == 1)) = true := by decide
example : dept_3afcb192b6e7_27 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_3afcb192b6e7_27 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_3afcb192b6e7_27 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_3afcb192b6e7_27 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
