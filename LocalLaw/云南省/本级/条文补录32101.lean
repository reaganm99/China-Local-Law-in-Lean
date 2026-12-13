import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十三条（节选）　农业行政主管部门
部门的职能领域与原文称谓
-/
def dept_7d44156e580f_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业" "行政主管部门" = some true)
theorem rule_7d44156e580f_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7d44156e580f_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业" "行政主管部门" = some true := by simp [dept_7d44156e580f_13]
example : dept_7d44156e580f_13 1 true (fun _ a f => some (a == "农业" && f == "行政主管部门")) = true := by decide
example : dept_7d44156e580f_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7d44156e580f_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_7d44156e580f_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第八条（节选）　新闻出版行政部门
部门的职能领域与原文称谓
-/
def dept_2599469c35d0_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "新闻出版" "行政部门" = some true)
theorem rule_2599469c35d0_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2599469c35d0_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "新闻出版" "行政部门" = some true := by simp [dept_2599469c35d0_8]
example : dept_2599469c35d0_8 1 true (fun _ a f => some (a == "新闻出版" && f == "行政部门")) = true := by decide
example : dept_2599469c35d0_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2599469c35d0_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_2599469c35d0_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第五条（节选）　畜牧兽医行政管理部门
部门的职能领域与原文称谓
-/
def dept_423421a802a5_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "行政管理部门" = some true)
theorem rule_423421a802a5_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_423421a802a5_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "行政管理部门" = some true := by simp [dept_423421a802a5_5]
example : dept_423421a802a5_5 1 true (fun _ a f => some (a == "畜牧兽医" && f == "行政管理部门")) = true := by decide
example : dept_423421a802a5_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_423421a802a5_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_423421a802a5_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十七条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_eb51bd8a8dac_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_eb51bd8a8dac_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eb51bd8a8dac_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_eb51bd8a8dac_17]
example : dept_eb51bd8a8dac_17 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_eb51bd8a8dac_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eb51bd8a8dac_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_eb51bd8a8dac_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十八条（节选）　林业行政部门
部门的职能领域与原文称谓
-/
def dept_d5fb545428a6_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政部门" = some true)
theorem rule_d5fb545428a6_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d5fb545428a6_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政部门" = some true := by simp [dept_d5fb545428a6_18]
example : dept_d5fb545428a6_18 1 true (fun _ a f => some (a == "林业" && f == "行政部门")) = true := by decide
example : dept_d5fb545428a6_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d5fb545428a6_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_d5fb545428a6_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第七条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_d16edf810fe1_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_d16edf810fe1_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d16edf810fe1_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_d16edf810fe1_7]
example : dept_d16edf810fe1_7 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_d16edf810fe1_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d16edf810fe1_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_d16edf810fe1_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十八条（节选）　地质矿产行政主管部门
部门的职能领域与原文称谓
-/
def dept_edc736bcaab6_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "地质矿产" "行政主管部门" = some true)
theorem rule_edc736bcaab6_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_edc736bcaab6_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "地质矿产" "行政主管部门" = some true := by simp [dept_edc736bcaab6_18]
example : dept_edc736bcaab6_18 1 true (fun _ a f => some (a == "地质矿产" && f == "行政主管部门")) = true := by decide
example : dept_edc736bcaab6_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_edc736bcaab6_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_edc736bcaab6_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_18edefbcb7cf_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_18edefbcb7cf_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_18edefbcb7cf_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_18edefbcb7cf_4]
example : dept_18edefbcb7cf_4 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_18edefbcb7cf_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_18edefbcb7cf_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_18edefbcb7cf_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_18edefbcb7cf_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_18edefbcb7cf_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_18edefbcb7cf_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_18edefbcb7cf_16]
example : dept_18edefbcb7cf_16 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_18edefbcb7cf_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_18edefbcb7cf_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_18edefbcb7cf_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第二十条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_476f89d34f92_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_476f89d34f92_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_476f89d34f92_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_476f89d34f92_20]
example : dept_476f89d34f92_20 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_476f89d34f92_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_476f89d34f92_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_476f89d34f92_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第二十二条（节选）　商务行政部门
部门的职能领域与原文称谓
-/
def dept_476f89d34f92_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "商务" "行政部门" = some true)
theorem rule_476f89d34f92_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_476f89d34f92_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "商务" "行政部门" = some true := by simp [dept_476f89d34f92_22]
example : dept_476f89d34f92_22 1 true (fun _ a f => some (a == "商务" && f == "行政部门")) = true := by decide
example : dept_476f89d34f92_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_476f89d34f92_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_476f89d34f92_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十一条（节选）　水行政主管部门
部门的职能领域与原文称谓
-/
def dept_0ce113956418_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "水" "行政主管部门" = some true)
theorem rule_0ce113956418_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0ce113956418_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "水" "行政主管部门" = some true := by simp [dept_0ce113956418_21]
example : dept_0ce113956418_21 1 true (fun _ a f => some (a == "水" && f == "行政主管部门")) = true := by decide
example : dept_0ce113956418_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0ce113956418_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_0ce113956418_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十七条（节选）　无线电管理机构
部门的职能领域与原文称谓
-/
def dept_aeea00442006_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理机构" = some true)
theorem rule_aeea00442006_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_aeea00442006_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理机构" = some true := by simp [dept_aeea00442006_27]
example : dept_aeea00442006_27 1 true (fun _ a f => some (a == "无线电" && f == "管理机构")) = true := by decide
example : dept_aeea00442006_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_aeea00442006_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_aeea00442006_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十九条（节选）　渔业行政主管部门
部门的职能领域与原文称谓
-/
def dept_2d2efe5c1d31_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true)
theorem rule_2d2efe5c1d31_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2d2efe5c1d31_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true := by simp [dept_2d2efe5c1d31_19]
example : dept_2d2efe5c1d31_19 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) = true := by decide
example : dept_2d2efe5c1d31_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2d2efe5c1d31_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_2d2efe5c1d31_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十条（节选）　地质矿产行政主管部门
部门的职能领域与原文称谓
-/
def dept_6f9021159113_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "地质矿产" "行政主管部门" = some true)
theorem rule_6f9021159113_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6f9021159113_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "地质矿产" "行政主管部门" = some true := by simp [dept_6f9021159113_40]
example : dept_6f9021159113_40 1 true (fun _ a f => some (a == "地质矿产" && f == "行政主管部门")) = true := by decide
example : dept_6f9021159113_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6f9021159113_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_6f9021159113_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第五条（节选）　劳动保障行政部门
部门的职能领域与原文称谓
-/
def dept_e4a7f96d9fec_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动保障" "行政部门" = some true)
theorem rule_e4a7f96d9fec_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e4a7f96d9fec_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动保障" "行政部门" = some true := by simp [dept_e4a7f96d9fec_5]
example : dept_e4a7f96d9fec_5 1 true (fun _ a f => some (a == "劳动保障" && f == "行政部门")) = true := by decide
example : dept_e4a7f96d9fec_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e4a7f96d9fec_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_e4a7f96d9fec_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十二条（节选）　卫生健康行政主管部门
部门的职能领域与原文称谓
-/
def dept_e18947a3f914_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政主管部门" = some true)
theorem rule_e18947a3f914_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e18947a3f914_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政主管部门" = some true := by simp [dept_e18947a3f914_22]
example : dept_e18947a3f914_22 1 true (fun _ a f => some (a == "卫生健康" && f == "行政主管部门")) = true := by decide
example : dept_e18947a3f914_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e18947a3f914_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_e18947a3f914_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十二条（节选）　药品监督管理部门
部门的职能领域与原文称谓
-/
def dept_517a249f2352_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "药品" "监督管理部门" = some true)
theorem rule_517a249f2352_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_517a249f2352_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "药品" "监督管理部门" = some true := by simp [dept_517a249f2352_32]
example : dept_517a249f2352_32 1 true (fun _ a f => some (a == "药品" && f == "监督管理部门")) = true := by decide
example : dept_517a249f2352_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_517a249f2352_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_517a249f2352_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第十三条（节选）　财政行政主管部门
部门的职能领域与原文称谓
-/
def dept_fc47210bdaa4_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "财政" "行政主管部门" = some true)
theorem rule_fc47210bdaa4_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fc47210bdaa4_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "财政" "行政主管部门" = some true := by simp [dept_fc47210bdaa4_13]
example : dept_fc47210bdaa4_13 1 true (fun _ a f => some (a == "财政" && f == "行政主管部门")) = true := by decide
example : dept_fc47210bdaa4_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fc47210bdaa4_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_fc47210bdaa4_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十八条（节选）　公安交通管理部门
部门的职能领域与原文称谓
-/
def dept_3448b42a8954_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理部门" = some true)
theorem rule_3448b42a8954_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3448b42a8954_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安交通" "管理部门" = some true := by simp [dept_3448b42a8954_18]
example : dept_3448b42a8954_18 1 true (fun _ a f => some (a == "公安交通" && f == "管理部门")) = true := by decide
example : dept_3448b42a8954_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3448b42a8954_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_3448b42a8954_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十九条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_3448b42a8954_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_3448b42a8954_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3448b42a8954_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_3448b42a8954_29]
example : dept_3448b42a8954_29 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_3448b42a8954_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3448b42a8954_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_3448b42a8954_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第八十九条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_3448b42a8954_89 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_3448b42a8954_89 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3448b42a8954_89 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_3448b42a8954_89]
example : dept_3448b42a8954_89 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_3448b42a8954_89 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3448b42a8954_89 1 true (fun _ _ _ => none) = false := by decide
example : dept_3448b42a8954_89 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
