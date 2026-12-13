import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十三条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_d04c90d55be5_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_d04c90d55be5_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d04c90d55be5_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_d04c90d55be5_13]
example : dept_d04c90d55be5_13 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_d04c90d55be5_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d04c90d55be5_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_d04c90d55be5_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十一条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_7a7bb120f123_61 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_7a7bb120f123_61 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7a7bb120f123_61 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_7a7bb120f123_61]
example : dept_7a7bb120f123_61 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_7a7bb120f123_61 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7a7bb120f123_61 1 true (fun _ _ _ => none) = false := by decide
example : dept_7a7bb120f123_61 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十三条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_7a7bb120f123_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_7a7bb120f123_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7a7bb120f123_63 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_7a7bb120f123_63]
example : dept_7a7bb120f123_63 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_7a7bb120f123_63 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7a7bb120f123_63 1 true (fun _ _ _ => none) = false := by decide
example : dept_7a7bb120f123_63 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第五条（节选）　房产行政主管部门
部门的职能领域与原文称谓
-/
def dept_3c433f1e91c9_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "房产" "行政主管部门" = some true)
theorem rule_3c433f1e91c9_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3c433f1e91c9_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "房产" "行政主管部门" = some true := by simp [dept_3c433f1e91c9_5]
example : dept_3c433f1e91c9_5 1 true (fun _ a f => some (a == "房产" && f == "行政主管部门")) = true := by decide
example : dept_3c433f1e91c9_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3c433f1e91c9_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_3c433f1e91c9_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ad0fbf75278_3 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_3 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ad0fbf75278_3]
example : dept_1ad0fbf75278_3 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ad0fbf75278_3 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_3 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_3 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ad0fbf75278_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ad0fbf75278_5]
example : dept_1ad0fbf75278_5 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ad0fbf75278_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ad0fbf75278_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ad0fbf75278_8]
example : dept_1ad0fbf75278_8 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ad0fbf75278_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ad0fbf75278_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ad0fbf75278_19]
example : dept_1ad0fbf75278_19 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ad0fbf75278_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十一条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_1ad0fbf75278_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_1ad0fbf75278_21]
example : dept_1ad0fbf75278_21 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_1ad0fbf75278_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ad0fbf75278_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ad0fbf75278_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ad0fbf75278_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ad0fbf75278_29]
example : dept_1ad0fbf75278_29 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ad0fbf75278_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ad0fbf75278_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ad0fbf75278_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十六条（节选）　科学技术行政部门
部门的职能领域与原文称谓
-/
def dept_d713a09afa9a_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "科学技术" "行政部门" = some true)
theorem rule_d713a09afa9a_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d713a09afa9a_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "科学技术" "行政部门" = some true := by simp [dept_d713a09afa9a_16]
example : dept_d713a09afa9a_16 1 true (fun _ a f => some (a == "科学技术" && f == "行政部门")) = true := by decide
example : dept_d713a09afa9a_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d713a09afa9a_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_d713a09afa9a_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十七条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_6af593f55ae3_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_6af593f55ae3_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6af593f55ae3_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_6af593f55ae3_17]
example : dept_6af593f55ae3_17 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_6af593f55ae3_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6af593f55ae3_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_6af593f55ae3_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十七条（节选）　价格主管部门
部门的职能领域与原文称谓
-/
def dept_bc76a49b776c_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true)
theorem rule_bc76a49b776c_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bc76a49b776c_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true := by simp [dept_bc76a49b776c_17]
example : dept_bc76a49b776c_17 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) = true := by decide
example : dept_bc76a49b776c_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bc76a49b776c_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_bc76a49b776c_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十九条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_788e56ce49a4_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_788e56ce49a4_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_788e56ce49a4_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_788e56ce49a4_39]
example : dept_788e56ce49a4_39 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_788e56ce49a4_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_788e56ce49a4_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_788e56ce49a4_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十八条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_788e56ce49a4_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_788e56ce49a4_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_788e56ce49a4_58 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_788e56ce49a4_58]
example : dept_788e56ce49a4_58 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_788e56ce49a4_58 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_788e56ce49a4_58 1 true (fun _ _ _ => none) = false := by decide
example : dept_788e56ce49a4_58 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十九条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_788e56ce49a4_59 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_788e56ce49a4_59 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_788e56ce49a4_59 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_788e56ce49a4_59]
example : dept_788e56ce49a4_59 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_788e56ce49a4_59 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_788e56ce49a4_59 1 true (fun _ _ _ => none) = false := by decide
example : dept_788e56ce49a4_59 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十二条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_788e56ce49a4_62 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_788e56ce49a4_62 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_788e56ce49a4_62 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_788e56ce49a4_62]
example : dept_788e56ce49a4_62 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_788e56ce49a4_62 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_788e56ce49a4_62 1 true (fun _ _ _ => none) = false := by decide
example : dept_788e56ce49a4_62 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十六条（节选）　林业主管部门
部门的职能领域与原文称谓
-/
def dept_49e360636412_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true)
theorem rule_49e360636412_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_49e360636412_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true := by simp [dept_49e360636412_36]
example : dept_49e360636412_36 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) = true := by decide
example : dept_49e360636412_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_49e360636412_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_49e360636412_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十七条（节选）　林业和草原主管部门
部门的职能领域与原文称谓
-/
def dept_686679d1da66_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "主管部门" = some true)
theorem rule_686679d1da66_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_686679d1da66_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "主管部门" = some true := by simp [dept_686679d1da66_17]
example : dept_686679d1da66_17 1 true (fun _ a f => some (a == "林业和草原" && f == "主管部门")) = true := by decide
example : dept_686679d1da66_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_686679d1da66_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_686679d1da66_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十四条（节选）　电力管理部门
部门的职能领域与原文称谓
-/
def dept_d70b7ebaa6e2_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "电力" "管理部门" = some true)
theorem rule_d70b7ebaa6e2_44 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d70b7ebaa6e2_44 subject inScope competent = true ↔ inScope = true ∧ competent subject "电力" "管理部门" = some true := by simp [dept_d70b7ebaa6e2_44]
example : dept_d70b7ebaa6e2_44 1 true (fun _ a f => some (a == "电力" && f == "管理部门")) = true := by decide
example : dept_d70b7ebaa6e2_44 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d70b7ebaa6e2_44 1 true (fun _ _ _ => none) = false := by decide
example : dept_d70b7ebaa6e2_44 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十九条（节选）　林业和草原主管部门
部门的职能领域与原文称谓
-/
def dept_7d0bac280339_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "主管部门" = some true)
theorem rule_7d0bac280339_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7d0bac280339_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "主管部门" = some true := by simp [dept_7d0bac280339_19]
example : dept_7d0bac280339_19 1 true (fun _ a f => some (a == "林业和草原" && f == "主管部门")) = true := by decide
example : dept_7d0bac280339_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7d0bac280339_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_7d0bac280339_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十七条（节选）　城市绿化主管部门
部门的职能领域与原文称谓
-/
def dept_7d0bac280339_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市绿化" "主管部门" = some true)
theorem rule_7d0bac280339_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7d0bac280339_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市绿化" "主管部门" = some true := by simp [dept_7d0bac280339_27]
example : dept_7d0bac280339_27 1 true (fun _ a f => some (a == "城市绿化" && f == "主管部门")) = true := by decide
example : dept_7d0bac280339_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7d0bac280339_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_7d0bac280339_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十一条（节选）　卫生主管部门
部门的职能领域与原文称谓
-/
def dept_5bf8b144e547_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "主管部门" = some true)
theorem rule_5bf8b144e547_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5bf8b144e547_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "主管部门" = some true := by simp [dept_5bf8b144e547_21]
example : dept_5bf8b144e547_21 1 true (fun _ a f => some (a == "卫生" && f == "主管部门")) = true := by decide
example : dept_5bf8b144e547_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5bf8b144e547_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_5bf8b144e547_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十四条（节选）　环境保护行政主管部门
部门的职能领域与原文称谓
-/
def dept_480a04fad682_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "环境保护" "行政主管部门" = some true)
theorem rule_480a04fad682_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_480a04fad682_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "环境保护" "行政主管部门" = some true := by simp [dept_480a04fad682_14]
example : dept_480a04fad682_14 1 true (fun _ a f => some (a == "环境保护" && f == "行政主管部门")) = true := by decide
example : dept_480a04fad682_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_480a04fad682_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_480a04fad682_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第十八条（节选）　市场监督管理部门
部门的职能领域与原文称谓
-/
def dept_47e0ed5558c2_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "市场" "监督管理部门" = some true)
theorem rule_47e0ed5558c2_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_47e0ed5558c2_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "市场" "监督管理部门" = some true := by simp [dept_47e0ed5558c2_18]
example : dept_47e0ed5558c2_18 1 true (fun _ a f => some (a == "市场" && f == "监督管理部门")) = true := by decide
example : dept_47e0ed5558c2_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_47e0ed5558c2_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_47e0ed5558c2_18 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
