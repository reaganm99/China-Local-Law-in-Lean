import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十九条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_256171ac2db3_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_256171ac2db3_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_256171ac2db3_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_256171ac2db3_39]
example : dept_256171ac2db3_39 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_256171ac2db3_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_256171ac2db3_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_256171ac2db3_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十五条（节选）　价格主管部门
部门的职能领域与原文称谓
-/
def dept_3496d91579d0_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true)
theorem rule_3496d91579d0_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3496d91579d0_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true := by simp [dept_3496d91579d0_35]
example : dept_3496d91579d0_35 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) = true := by decide
example : dept_3496d91579d0_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3496d91579d0_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_3496d91579d0_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_4a2c796ccf81_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_4a2c796ccf81_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4a2c796ccf81_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_4a2c796ccf81_10]
example : dept_4a2c796ccf81_10 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_4a2c796ccf81_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4a2c796ccf81_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_4a2c796ccf81_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十一条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_4a2c796ccf81_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_4a2c796ccf81_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4a2c796ccf81_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_4a2c796ccf81_21]
example : dept_4a2c796ccf81_21 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_4a2c796ccf81_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4a2c796ccf81_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_4a2c796ccf81_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十七条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_4a2c796ccf81_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_4a2c796ccf81_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4a2c796ccf81_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_4a2c796ccf81_27]
example : dept_4a2c796ccf81_27 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_4a2c796ccf81_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4a2c796ccf81_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_4a2c796ccf81_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十一条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_4a2c796ccf81_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_4a2c796ccf81_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4a2c796ccf81_41 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_4a2c796ccf81_41]
example : dept_4a2c796ccf81_41 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_4a2c796ccf81_41 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4a2c796ccf81_41 1 true (fun _ _ _ => none) = false := by decide
example : dept_4a2c796ccf81_41 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十三条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_4a2c796ccf81_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_4a2c796ccf81_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4a2c796ccf81_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_4a2c796ccf81_43]
example : dept_4a2c796ccf81_43 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_4a2c796ccf81_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4a2c796ccf81_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_4a2c796ccf81_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十七条（节选）　生态环境主管部门
部门的职能领域与原文称谓
-/
def dept_81eb94a0b204_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "生态环境" "主管部门" = some true)
theorem rule_81eb94a0b204_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_81eb94a0b204_47 subject inScope competent = true ↔ inScope = true ∧ competent subject "生态环境" "主管部门" = some true := by simp [dept_81eb94a0b204_47]
example : dept_81eb94a0b204_47 1 true (fun _ a f => some (a == "生态环境" && f == "主管部门")) = true := by decide
example : dept_81eb94a0b204_47 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_81eb94a0b204_47 1 true (fun _ _ _ => none) = false := by decide
example : dept_81eb94a0b204_47 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_9d7d8f4f1e0e_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_9d7d8f4f1e0e_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9d7d8f4f1e0e_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_9d7d8f4f1e0e_3]
example : dept_9d7d8f4f1e0e_3 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_9d7d8f4f1e0e_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9d7d8f4f1e0e_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_9d7d8f4f1e0e_3 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_9d7d8f4f1e0e_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_9d7d8f4f1e0e_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9d7d8f4f1e0e_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_9d7d8f4f1e0e_32]
example : dept_9d7d8f4f1e0e_32 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_9d7d8f4f1e0e_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9d7d8f4f1e0e_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_9d7d8f4f1e0e_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_9d7d8f4f1e0e_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_9d7d8f4f1e0e_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9d7d8f4f1e0e_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_9d7d8f4f1e0e_34]
example : dept_9d7d8f4f1e0e_34 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_9d7d8f4f1e0e_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9d7d8f4f1e0e_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_9d7d8f4f1e0e_34 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_9d7d8f4f1e0e_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_9d7d8f4f1e0e_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9d7d8f4f1e0e_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_9d7d8f4f1e0e_35]
example : dept_9d7d8f4f1e0e_35 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_9d7d8f4f1e0e_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9d7d8f4f1e0e_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_9d7d8f4f1e0e_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十六条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_9d7d8f4f1e0e_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_9d7d8f4f1e0e_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9d7d8f4f1e0e_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_9d7d8f4f1e0e_36]
example : dept_9d7d8f4f1e0e_36 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_9d7d8f4f1e0e_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9d7d8f4f1e0e_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_9d7d8f4f1e0e_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十四条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_4f0ce48c8e81_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_4f0ce48c8e81_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4f0ce48c8e81_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_4f0ce48c8e81_14]
example : dept_4f0ce48c8e81_14 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_4f0ce48c8e81_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4f0ce48c8e81_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_4f0ce48c8e81_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十七条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_4f0ce48c8e81_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_4f0ce48c8e81_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4f0ce48c8e81_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_4f0ce48c8e81_17]
example : dept_4f0ce48c8e81_17 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_4f0ce48c8e81_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4f0ce48c8e81_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_4f0ce48c8e81_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十三条（节选）　市场监督管理部门
部门的职能领域与原文称谓
-/
def dept_90ce0cc03161_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "市场" "监督管理部门" = some true)
theorem rule_90ce0cc03161_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_90ce0cc03161_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "市场" "监督管理部门" = some true := by simp [dept_90ce0cc03161_33]
example : dept_90ce0cc03161_33 1 true (fun _ a f => some (a == "市场" && f == "监督管理部门")) = true := by decide
example : dept_90ce0cc03161_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_90ce0cc03161_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_90ce0cc03161_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十八条（节选）　城市管理部门
部门的职能领域与原文称谓
-/
def dept_780393bb079a_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市" "管理部门" = some true)
theorem rule_780393bb079a_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_780393bb079a_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市" "管理部门" = some true := by simp [dept_780393bb079a_28]
example : dept_780393bb079a_28 1 true (fun _ a f => some (a == "城市" && f == "管理部门")) = true := by decide
example : dept_780393bb079a_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_780393bb079a_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_780393bb079a_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十五条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_1c587638c036_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_1c587638c036_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1c587638c036_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_1c587638c036_35]
example : dept_1c587638c036_35 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_1c587638c036_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1c587638c036_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_1c587638c036_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十六条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_1c587638c036_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_1c587638c036_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1c587638c036_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_1c587638c036_36]
example : dept_1c587638c036_36 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_1c587638c036_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1c587638c036_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_1c587638c036_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十九条（节选）　反洗钱主管部门
部门的职能领域与原文称谓
-/
def dept_031f7a523a6c_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "主管部门" = some true)
theorem rule_031f7a523a6c_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_031f7a523a6c_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "主管部门" = some true := by simp [dept_031f7a523a6c_19]
example : dept_031f7a523a6c_19 1 true (fun _ a f => some (a == "反洗钱" && f == "主管部门")) = true := by decide
example : dept_031f7a523a6c_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_031f7a523a6c_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_031f7a523a6c_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十一条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_2e395d601de4_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_2e395d601de4_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2e395d601de4_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_2e395d601de4_11]
example : dept_2e395d601de4_11 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_2e395d601de4_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2e395d601de4_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_2e395d601de4_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十三条（节选）　保密行政管理部门
部门的职能领域与原文称谓
-/
def dept_9eda0f7342eb_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "保密" "行政管理部门" = some true)
theorem rule_9eda0f7342eb_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9eda0f7342eb_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "保密" "行政管理部门" = some true := by simp [dept_9eda0f7342eb_13]
example : dept_9eda0f7342eb_13 1 true (fun _ a f => some (a == "保密" && f == "行政管理部门")) = true := by decide
example : dept_9eda0f7342eb_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9eda0f7342eb_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_9eda0f7342eb_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十八条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_50e39f718b2e_98 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_50e39f718b2e_98 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_50e39f718b2e_98 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_50e39f718b2e_98]
example : dept_50e39f718b2e_98 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_50e39f718b2e_98 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_50e39f718b2e_98 1 true (fun _ _ _ => none) = false := by decide
example : dept_50e39f718b2e_98 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十二条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_0df778fd1941_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_0df778fd1941_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0df778fd1941_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_0df778fd1941_12]
example : dept_0df778fd1941_12 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_0df778fd1941_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0df778fd1941_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_0df778fd1941_12 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
