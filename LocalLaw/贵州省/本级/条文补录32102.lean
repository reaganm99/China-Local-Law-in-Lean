import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十四条（节选）　市场监督管理部门
部门的职能领域与原文称谓
-/
def dept_aa7ebbb6ff91_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "市场" "监督管理部门" = some true)
theorem rule_aa7ebbb6ff91_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_aa7ebbb6ff91_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "市场" "监督管理部门" = some true := by simp [dept_aa7ebbb6ff91_14]
example : dept_aa7ebbb6ff91_14 1 true (fun _ a f => some (a == "市场" && f == "监督管理部门")) = true := by decide
example : dept_aa7ebbb6ff91_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_aa7ebbb6ff91_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_aa7ebbb6ff91_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_73200ebca73d_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_73200ebca73d_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_73200ebca73d_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_73200ebca73d_3]
example : dept_73200ebca73d_3 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_73200ebca73d_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_73200ebca73d_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_73200ebca73d_3 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_73200ebca73d_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_73200ebca73d_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_73200ebca73d_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_73200ebca73d_20]
example : dept_73200ebca73d_20 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_73200ebca73d_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_73200ebca73d_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_73200ebca73d_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_73200ebca73d_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_73200ebca73d_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_73200ebca73d_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_73200ebca73d_22]
example : dept_73200ebca73d_22 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_73200ebca73d_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_73200ebca73d_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_73200ebca73d_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_73200ebca73d_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_73200ebca73d_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_73200ebca73d_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_73200ebca73d_29]
example : dept_73200ebca73d_29 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_73200ebca73d_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_73200ebca73d_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_73200ebca73d_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十一条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_c6be35123998_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_c6be35123998_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c6be35123998_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_c6be35123998_21]
example : dept_c6be35123998_21 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_c6be35123998_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c6be35123998_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_c6be35123998_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第二十八条（节选）　水行政主管部门
部门的职能领域与原文称谓
-/
def dept_1f2bc661ef49_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "水" "行政主管部门" = some true)
theorem rule_1f2bc661ef49_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1f2bc661ef49_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "水" "行政主管部门" = some true := by simp [dept_1f2bc661ef49_28]
example : dept_1f2bc661ef49_28 1 true (fun _ a f => some (a == "水" && f == "行政主管部门")) = true := by decide
example : dept_1f2bc661ef49_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1f2bc661ef49_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_1f2bc661ef49_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十九条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_fc22918bcd9f_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_fc22918bcd9f_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fc22918bcd9f_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_fc22918bcd9f_19]
example : dept_fc22918bcd9f_19 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_fc22918bcd9f_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fc22918bcd9f_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_fc22918bcd9f_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十八条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_a05095de9da9_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_a05095de9da9_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a05095de9da9_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_a05095de9da9_28]
example : dept_a05095de9da9_28 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_a05095de9da9_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a05095de9da9_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_a05095de9da9_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十九条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_a05095de9da9_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_a05095de9da9_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a05095de9da9_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_a05095de9da9_29]
example : dept_a05095de9da9_29 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_a05095de9da9_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a05095de9da9_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_a05095de9da9_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十三条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_41498039b0bb_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_41498039b0bb_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_41498039b0bb_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_41498039b0bb_13]
example : dept_41498039b0bb_13 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_41498039b0bb_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_41498039b0bb_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_41498039b0bb_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十八条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_38af5d638033_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_38af5d638033_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_38af5d638033_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_38af5d638033_48]
example : dept_38af5d638033_48 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_38af5d638033_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_38af5d638033_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_38af5d638033_48 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
