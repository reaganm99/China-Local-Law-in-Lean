import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十七条（节选）　自然资源主管部门
部门的职能领域与原文称谓
-/
def dept_dfbd274d6aa0_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "自然资源" "主管部门" = some true)
theorem rule_dfbd274d6aa0_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_dfbd274d6aa0_57 subject inScope competent = true ↔ inScope = true ∧ competent subject "自然资源" "主管部门" = some true := by simp [dept_dfbd274d6aa0_57]
example : dept_dfbd274d6aa0_57 1 true (fun _ a f => some (a == "自然资源" && f == "主管部门")) = true := by decide
example : dept_dfbd274d6aa0_57 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_dfbd274d6aa0_57 1 true (fun _ _ _ => none) = false := by decide
example : dept_dfbd274d6aa0_57 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_233cc09763ac_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_233cc09763ac_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_233cc09763ac_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_233cc09763ac_12]
example : dept_233cc09763ac_12 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_233cc09763ac_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_233cc09763ac_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_233cc09763ac_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_233cc09763ac_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_233cc09763ac_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_233cc09763ac_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_233cc09763ac_31]
example : dept_233cc09763ac_31 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_233cc09763ac_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_233cc09763ac_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_233cc09763ac_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_233cc09763ac_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_233cc09763ac_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_233cc09763ac_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_233cc09763ac_38]
example : dept_233cc09763ac_38 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_233cc09763ac_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_233cc09763ac_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_233cc09763ac_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_233cc09763ac_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_233cc09763ac_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_233cc09763ac_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_233cc09763ac_39]
example : dept_233cc09763ac_39 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_233cc09763ac_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_233cc09763ac_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_233cc09763ac_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十八条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_c5e5fcb31220_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_c5e5fcb31220_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c5e5fcb31220_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_c5e5fcb31220_18]
example : dept_c5e5fcb31220_18 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_c5e5fcb31220_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c5e5fcb31220_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_c5e5fcb31220_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十七条（节选）　卫生计生行政部门
部门的职能领域与原文称谓
-/
def dept_9760137ced04_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生计生" "行政部门" = some true)
theorem rule_9760137ced04_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9760137ced04_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生计生" "行政部门" = some true := by simp [dept_9760137ced04_17]
example : dept_9760137ced04_17 1 true (fun _ a f => some (a == "卫生计生" && f == "行政部门")) = true := by decide
example : dept_9760137ced04_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9760137ced04_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_9760137ced04_17 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
