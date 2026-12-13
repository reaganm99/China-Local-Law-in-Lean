import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十九条（节选）　劳动行政部门
部门的职能领域与原文称谓
-/
def dept_1cd99d1303c2_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政部门" = some true)
theorem rule_1cd99d1303c2_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1cd99d1303c2_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政部门" = some true := by simp [dept_1cd99d1303c2_39]
example : dept_1cd99d1303c2_39 1 true (fun _ a f => some (a == "劳动" && f == "行政部门")) = true := by decide
example : dept_1cd99d1303c2_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1cd99d1303c2_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_1cd99d1303c2_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第四十三条（节选）　药品监督管理部门
部门的职能领域与原文称谓
-/
def dept_d03b0556b916_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true)
theorem rule_d03b0556b916_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d03b0556b916_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true := by simp [dept_d03b0556b916_43]
example : dept_d03b0556b916_43 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) = true := by decide
example : dept_d03b0556b916_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d03b0556b916_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_d03b0556b916_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_d12e171e09d9_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_d12e171e09d9_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d12e171e09d9_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_d12e171e09d9_6]
example : dept_d12e171e09d9_6 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_d12e171e09d9_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d12e171e09d9_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_d12e171e09d9_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_d12e171e09d9_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_d12e171e09d9_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d12e171e09d9_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_d12e171e09d9_9]
example : dept_d12e171e09d9_9 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_d12e171e09d9_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d12e171e09d9_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_d12e171e09d9_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_d12e171e09d9_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_d12e171e09d9_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d12e171e09d9_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_d12e171e09d9_10]
example : dept_d12e171e09d9_10 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_d12e171e09d9_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d12e171e09d9_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_d12e171e09d9_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_d12e171e09d9_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_d12e171e09d9_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d12e171e09d9_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_d12e171e09d9_11]
example : dept_d12e171e09d9_11 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_d12e171e09d9_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d12e171e09d9_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_d12e171e09d9_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第二十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_d12e171e09d9_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_d12e171e09d9_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d12e171e09d9_25 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_d12e171e09d9_25]
example : dept_d12e171e09d9_25 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_d12e171e09d9_25 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d12e171e09d9_25 1 true (fun _ _ _ => none) = false := by decide
example : dept_d12e171e09d9_25 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十二条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_2ff30bc3e53e_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_2ff30bc3e53e_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2ff30bc3e53e_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_2ff30bc3e53e_12]
example : dept_2ff30bc3e53e_12 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_2ff30bc3e53e_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2ff30bc3e53e_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_2ff30bc3e53e_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十三条（节选）　劳动行政主管部门
部门的职能领域与原文称谓
-/
def dept_6ecc53321c72_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政主管部门" = some true)
theorem rule_6ecc53321c72_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6ecc53321c72_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政主管部门" = some true := by simp [dept_6ecc53321c72_33]
example : dept_6ecc53321c72_33 1 true (fun _ a f => some (a == "劳动" && f == "行政主管部门")) = true := by decide
example : dept_6ecc53321c72_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6ecc53321c72_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_6ecc53321c72_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第八条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_58f859f8a158_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_58f859f8a158_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_58f859f8a158_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_58f859f8a158_8]
example : dept_58f859f8a158_8 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_58f859f8a158_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_58f859f8a158_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_58f859f8a158_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十二条（节选）　广播电视行政管理部门
部门的职能领域与原文称谓
-/
def dept_ea0cb3dc4372_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "广播电视" "行政管理部门" = some true)
theorem rule_ea0cb3dc4372_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ea0cb3dc4372_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "广播电视" "行政管理部门" = some true := by simp [dept_ea0cb3dc4372_22]
example : dept_ea0cb3dc4372_22 1 true (fun _ a f => some (a == "广播电视" && f == "行政管理部门")) = true := by decide
example : dept_ea0cb3dc4372_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ea0cb3dc4372_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_ea0cb3dc4372_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十九条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_1dfc8830a085_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_1dfc8830a085_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1dfc8830a085_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_1dfc8830a085_29]
example : dept_1dfc8830a085_29 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_1dfc8830a085_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1dfc8830a085_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_1dfc8830a085_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四条（节选）　物业管理委员会
部门的职能领域与原文称谓
-/
def dept_f97e84ca3def_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "物业" "管理委员会" = some true)
theorem rule_f97e84ca3def_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f97e84ca3def_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "物业" "管理委员会" = some true := by simp [dept_f97e84ca3def_4]
example : dept_f97e84ca3def_4 1 true (fun _ a f => some (a == "物业" && f == "管理委员会")) = true := by decide
example : dept_f97e84ca3def_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f97e84ca3def_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_f97e84ca3def_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十九条（节选）　畜牧业主管部门
部门的职能领域与原文称谓
-/
def dept_f4d2cdaac189_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧业" "主管部门" = some true)
theorem rule_f4d2cdaac189_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f4d2cdaac189_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧业" "主管部门" = some true := by simp [dept_f4d2cdaac189_29]
example : dept_f4d2cdaac189_29 1 true (fun _ a f => some (a == "畜牧业" && f == "主管部门")) = true := by decide
example : dept_f4d2cdaac189_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f4d2cdaac189_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_f4d2cdaac189_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十八条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_f4d2cdaac189_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_f4d2cdaac189_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f4d2cdaac189_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_f4d2cdaac189_48]
example : dept_f4d2cdaac189_48 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_f4d2cdaac189_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f4d2cdaac189_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_f4d2cdaac189_48 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
