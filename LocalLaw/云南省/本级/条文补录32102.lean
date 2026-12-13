import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十二条（节选）　卫生行政部门批准
指定领域的行政办理机关与行为
-/
def dept_eb51bd8a8dac_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "批准" = some true)
theorem rule_eb51bd8a8dac_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_eb51bd8a8dac_22 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true ∧ action subject "批准" = some true := by simp [dept_eb51bd8a8dac_22]
example : dept_eb51bd8a8dac_22 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_eb51bd8a8dac_22 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_eb51bd8a8dac_22 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_eb51bd8a8dac_22 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_eb51bd8a8dac_22 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第九条（节选）　广播电视行政主管部门验收
指定领域的行政办理机关与行为
-/
def dept_729dd2e81900_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "广播电视" "行政主管部门" = some true ∧ action subject "验收" = some true)
theorem rule_729dd2e81900_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_729dd2e81900_9 subject inScope competent action = true ↔ inScope = true ∧ competent subject "广播电视" "行政主管部门" = some true ∧ action subject "验收" = some true := by simp [dept_729dd2e81900_9]
example : dept_729dd2e81900_9 1 true (fun _ a f => some (a == "广播电视" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_729dd2e81900_9 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_729dd2e81900_9 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_729dd2e81900_9 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_729dd2e81900_9 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第四十三条（节选）　气象主管机构颁发
指定领域的行政办理机关与行为
-/
def dept_f9edccf1ee61_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true ∧ action subject "颁发" = some true)
theorem rule_f9edccf1ee61_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_f9edccf1ee61_43 subject inScope competent action = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true ∧ action subject "颁发" = some true := by simp [dept_f9edccf1ee61_43]
example : dept_f9edccf1ee61_43 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) (fun i _ => some (i == 1)) = true := by decide
example : dept_f9edccf1ee61_43 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_f9edccf1ee61_43 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_f9edccf1ee61_43 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_f9edccf1ee61_43 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十七条（节选）　药品监督管理部门批准
指定领域的行政办理机关与行为
-/
def dept_517a249f2352_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true)
theorem rule_517a249f2352_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_517a249f2352_17 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true := by simp [dept_517a249f2352_17]
example : dept_517a249f2352_17 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_517a249f2352_17 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_17 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_17 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_17 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十三条（节选）　药品监督管理部门审核批准
指定领域的行政办理机关与行为
-/
def dept_517a249f2352_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "审核批准" = some true)
theorem rule_517a249f2352_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_517a249f2352_23 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "审核批准" = some true := by simp [dept_517a249f2352_23]
example : dept_517a249f2352_23 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_517a249f2352_23 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_23 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_23 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_23 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十五条（节选）　药品监督管理部门批准
指定领域的行政办理机关与行为
-/
def dept_517a249f2352_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true)
theorem rule_517a249f2352_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_517a249f2352_25 subject inScope competent action = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true ∧ action subject "批准" = some true := by simp [dept_517a249f2352_25]
example : dept_517a249f2352_25 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_517a249f2352_25 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_25 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_25 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_517a249f2352_25 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
