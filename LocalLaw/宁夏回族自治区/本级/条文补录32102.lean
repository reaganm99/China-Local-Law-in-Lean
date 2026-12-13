import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十六条（节选）　交通运输主管部门同意
指定领域的行政办理机关与行为
-/
def dept_1db3dfbe6d54_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true ∧ action subject "同意" = some true)
theorem rule_1db3dfbe6d54_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_1db3dfbe6d54_16 subject inScope competent action = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true ∧ action subject "同意" = some true := by simp [dept_1db3dfbe6d54_16]
example : dept_1db3dfbe6d54_16 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_1db3dfbe6d54_16 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_1db3dfbe6d54_16 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_1db3dfbe6d54_16 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_1db3dfbe6d54_16 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十六条（节选）　农业农村主管部门验收
指定领域的行政办理机关与行为
-/
def dept_4a2c796ccf81_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true ∧ action subject "验收" = some true)
theorem rule_4a2c796ccf81_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_4a2c796ccf81_26 subject inScope competent action = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true ∧ action subject "验收" = some true := by simp [dept_4a2c796ccf81_26]
example : dept_4a2c796ccf81_26 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_4a2c796ccf81_26 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_4a2c796ccf81_26 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_4a2c796ccf81_26 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_4a2c796ccf81_26 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十二条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_9d7d8f4f1e0e_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_9d7d8f4f1e0e_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9d7d8f4f1e0e_12 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_9d7d8f4f1e0e_12]
example : dept_9d7d8f4f1e0e_12 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9d7d8f4f1e0e_12 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_12 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_12 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_12 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十四条（节选）　人民防空主管部门审查同意
指定领域的行政办理机关与行为
-/
def dept_9d7d8f4f1e0e_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审查同意" = some true)
theorem rule_9d7d8f4f1e0e_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9d7d8f4f1e0e_14 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "审查同意" = some true := by simp [dept_9d7d8f4f1e0e_14]
example : dept_9d7d8f4f1e0e_14 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9d7d8f4f1e0e_14 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_14 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_14 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_14 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第二十五条（节选）　人民防空主管部门批准
指定领域的行政办理机关与行为
-/
def dept_9d7d8f4f1e0e_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true)
theorem rule_9d7d8f4f1e0e_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9d7d8f4f1e0e_25 subject inScope competent action = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true ∧ action subject "批准" = some true := by simp [dept_9d7d8f4f1e0e_25]
example : dept_9d7d8f4f1e0e_25 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9d7d8f4f1e0e_25 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_25 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_25 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9d7d8f4f1e0e_25 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十二条（节选）　保密行政管理部门备案
指定领域的行政办理机关与行为
-/
def dept_9eda0f7342eb_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "保密" "行政管理部门" = some true ∧ action subject "备案" = some true)
theorem rule_9eda0f7342eb_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9eda0f7342eb_12 subject inScope competent action = true ↔ inScope = true ∧ competent subject "保密" "行政管理部门" = some true ∧ action subject "备案" = some true := by simp [dept_9eda0f7342eb_12]
example : dept_9eda0f7342eb_12 1 true (fun _ a f => some (a == "保密" && f == "行政管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9eda0f7342eb_12 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9eda0f7342eb_12 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9eda0f7342eb_12 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9eda0f7342eb_12 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
