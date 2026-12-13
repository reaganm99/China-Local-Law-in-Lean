import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十三条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_e9342f51833b_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_e9342f51833b_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e9342f51833b_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_e9342f51833b_13]
example : dept_e9342f51833b_13 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_e9342f51833b_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e9342f51833b_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_e9342f51833b_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第七十三条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_831da815302e_73 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_831da815302e_73 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_831da815302e_73 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_831da815302e_73]
example : dept_831da815302e_73 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_831da815302e_73 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_831da815302e_73 1 true (fun _ _ _ => none) = false := by decide
example : dept_831da815302e_73 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十七条（节选）　退役军人事务主管部门
部门的职能领域与原文称谓
-/
def dept_4fc0fa2ae057_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true)
theorem rule_4fc0fa2ae057_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4fc0fa2ae057_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true := by simp [dept_4fc0fa2ae057_17]
example : dept_4fc0fa2ae057_17 1 true (fun _ a f => some (a == "退役军人事务" && f == "主管部门")) = true := by decide
example : dept_4fc0fa2ae057_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4fc0fa2ae057_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_4fc0fa2ae057_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十一条（节选）　退役军人事务主管部门
部门的职能领域与原文称谓
-/
def dept_4fc0fa2ae057_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true)
theorem rule_4fc0fa2ae057_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4fc0fa2ae057_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "退役军人事务" "主管部门" = some true := by simp [dept_4fc0fa2ae057_31]
example : dept_4fc0fa2ae057_31 1 true (fun _ a f => some (a == "退役军人事务" && f == "主管部门")) = true := by decide
example : dept_4fc0fa2ae057_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4fc0fa2ae057_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_4fc0fa2ae057_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十一条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_e318118f0e45_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_e318118f0e45_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e318118f0e45_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_e318118f0e45_31]
example : dept_e318118f0e45_31 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_e318118f0e45_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e318118f0e45_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_e318118f0e45_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十八条（节选）　空中交通管理机构
部门的职能领域与原文称谓
-/
def dept_a2d805f53855_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "空中交通" "管理机构" = some true)
theorem rule_a2d805f53855_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a2d805f53855_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "空中交通" "管理机构" = some true := by simp [dept_a2d805f53855_18]
example : dept_a2d805f53855_18 1 true (fun _ a f => some (a == "空中交通" && f == "管理机构")) = true := by decide
example : dept_a2d805f53855_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a2d805f53855_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_a2d805f53855_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_7]
example : dept_313f0374b5f5_7 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_27]
example : dept_313f0374b5f5_27 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_30]
example : dept_313f0374b5f5_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_33]
example : dept_313f0374b5f5_33 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_38]
example : dept_313f0374b5f5_38 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_313f0374b5f5_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_313f0374b5f5_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_313f0374b5f5_44 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_313f0374b5f5_44]
example : dept_313f0374b5f5_44 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_313f0374b5f5_44 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_313f0374b5f5_44 1 true (fun _ _ _ => none) = false := by decide
example : dept_313f0374b5f5_44 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第四条（节选）　海事管理机构
部门的职能领域与原文称谓
-/
def dept_d7b5c707d80f_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "海事" "管理机构" = some true)
theorem rule_d7b5c707d80f_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d7b5c707d80f_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "海事" "管理机构" = some true := by simp [dept_d7b5c707d80f_4]
example : dept_d7b5c707d80f_4 1 true (fun _ a f => some (a == "海事" && f == "管理机构")) = true := by decide
example : dept_d7b5c707d80f_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d7b5c707d80f_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_d7b5c707d80f_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第二十九条（节选）　房地产主管部门
部门的职能领域与原文称谓
-/
def dept_6f620ce6e5e2_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "房地产" "主管部门" = some true)
theorem rule_6f620ce6e5e2_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6f620ce6e5e2_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "房地产" "主管部门" = some true := by simp [dept_6f620ce6e5e2_29]
example : dept_6f620ce6e5e2_29 1 true (fun _ a f => some (a == "房地产" && f == "主管部门")) = true := by decide
example : dept_6f620ce6e5e2_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6f620ce6e5e2_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_6f620ce6e5e2_29 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
