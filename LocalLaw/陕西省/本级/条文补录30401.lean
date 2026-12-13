import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第四十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7d5f79c19065_46 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7d5f79c19065_46 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7d5f79c19065_46 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7d5f79c19065_46]
example : tierCheck_7d5f79c19065_46 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7d5f79c19065_46 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7d5f79c19065_46 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7d5f79c19065_46 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十七条（节选）　县级以上食品药品监督管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_96f5d98f296a_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "食品药品监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_96f5d98f296a_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_96f5d98f296a_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "食品药品监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_96f5d98f296a_37]
example : tierCheck_96f5d98f296a_37 true true "食品药品监督管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_96f5d98f296a_37 true true "食品药品监督管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_96f5d98f296a_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_96f5d98f296a_37 true false "食品药品监督管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第四十一条（节选）　县级以上食品药品监督管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_96f5d98f296a_41 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "食品药品监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_96f5d98f296a_41 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_96f5d98f296a_41 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "食品药品监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_96f5d98f296a_41]
example : tierCheck_96f5d98f296a_41 true true "食品药品监督管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_96f5d98f296a_41 true true "食品药品监督管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_96f5d98f296a_41 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_96f5d98f296a_41 true false "食品药品监督管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十条（节选）　县级以上农业农村主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_711a5c838513_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_711a5c838513_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_711a5c838513_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_711a5c838513_20]
example : tierCheck_711a5c838513_20 true true "农业农村主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_711a5c838513_20 true true "农业农村主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_711a5c838513_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_711a5c838513_20 true false "农业农村主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_06f6b2a2872b_34 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_06f6b2a2872b_34 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_06f6b2a2872b_34 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_06f6b2a2872b_34]
example : tierCheck_06f6b2a2872b_34 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_06f6b2a2872b_34 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_06f6b2a2872b_34 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_06f6b2a2872b_34 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_06f6b2a2872b_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_06f6b2a2872b_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_06f6b2a2872b_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_06f6b2a2872b_40]
example : tierCheck_06f6b2a2872b_40 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_06f6b2a2872b_40 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_06f6b2a2872b_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_06f6b2a2872b_40 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十三条（节选）　县级以上地方各级人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_b2b4f1052571_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b2b4f1052571_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b2b4f1052571_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b2b4f1052571_33]
example : tierCheck_b2b4f1052571_33 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b2b4f1052571_33 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b2b4f1052571_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b2b4f1052571_33 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十条（节选）　县级以上卫生健康行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ea4629deffd2_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生健康行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ea4629deffd2_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ea4629deffd2_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生健康行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ea4629deffd2_20]
example : tierCheck_ea4629deffd2_20 true true "卫生健康行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ea4629deffd2_20 true true "卫生健康行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_20 true false "卫生健康行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十四条（节选）　县级以上农业农村行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ea4629deffd2_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "农业农村行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ea4629deffd2_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ea4629deffd2_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "农业农村行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ea4629deffd2_24]
example : tierCheck_ea4629deffd2_24 true true "农业农村行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ea4629deffd2_24 true true "农业农村行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_24 true false "农业农村行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十四条（节选）　县级以上农业农村行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ea4629deffd2_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "农业农村行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ea4629deffd2_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ea4629deffd2_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "农业农村行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ea4629deffd2_44]
example : tierCheck_ea4629deffd2_44 true true "农业农村行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ea4629deffd2_44 true true "农业农村行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ea4629deffd2_44 true false "农业农村行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_8aee92e0b832_55 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8aee92e0b832_55 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8aee92e0b832_55 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8aee92e0b832_55]
example : tierCheck_8aee92e0b832_55 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8aee92e0b832_55 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8aee92e0b832_55 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8aee92e0b832_55 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第四十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_561be661a124_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_561be661a124_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_561be661a124_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_561be661a124_47]
example : tierCheck_561be661a124_47 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_561be661a124_47 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_561be661a124_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_561be661a124_47 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第四十四条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_bdb3d05b3392_44 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_bdb3d05b3392_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bdb3d05b3392_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_bdb3d05b3392_44]
example : tierCheck_bdb3d05b3392_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_bdb3d05b3392_44 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_bdb3d05b3392_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bdb3d05b3392_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第五条（节选）　县级以上生态环境主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_66410aa3f088_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_66410aa3f088_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_66410aa3f088_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_66410aa3f088_5]
example : tierCheck_66410aa3f088_5 true true "生态环境主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_66410aa3f088_5 true true "生态环境主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_66410aa3f088_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_66410aa3f088_5 true false "生态环境主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十九条（节选）　县级以上生态环境主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_66410aa3f088_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_66410aa3f088_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_66410aa3f088_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_66410aa3f088_19]
example : tierCheck_66410aa3f088_19 true true "生态环境主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_66410aa3f088_19 true true "生态环境主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_66410aa3f088_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_66410aa3f088_19 true false "生态环境主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十一条（节选）　县级以上林业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_c71534bd0c83_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "林业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c71534bd0c83_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c71534bd0c83_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "林业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c71534bd0c83_31]
example : tierCheck_c71534bd0c83_31 true true "林业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c71534bd0c83_31 true true "林业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c71534bd0c83_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c71534bd0c83_31 true false "林业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c71534bd0c83_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c71534bd0c83_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c71534bd0c83_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c71534bd0c83_44]
example : tierCheck_c71534bd0c83_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c71534bd0c83_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c71534bd0c83_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c71534bd0c83_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十七条（节选）　县级以上标准化行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_68fd06760ad0_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "标准化行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_68fd06760ad0_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_68fd06760ad0_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "标准化行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_68fd06760ad0_37]
example : tierCheck_68fd06760ad0_37 true true "标准化行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_68fd06760ad0_37 true true "标准化行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_68fd06760ad0_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_68fd06760ad0_37 true false "标准化行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_882d21ad74e2_34 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_882d21ad74e2_34 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_882d21ad74e2_34 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_882d21ad74e2_34]
example : tierCheck_882d21ad74e2_34 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_882d21ad74e2_34 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_882d21ad74e2_34 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_882d21ad74e2_34 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a983eb2c3aed_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a983eb2c3aed_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a983eb2c3aed_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a983eb2c3aed_11]
example : tierCheck_a983eb2c3aed_11 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a983eb2c3aed_11 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a983eb2c3aed_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a983eb2c3aed_11 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十二条（节选）　县级以上卫生和计划生育行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_cd25b39cb4e5_42 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_cd25b39cb4e5_42 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_cd25b39cb4e5_42 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_cd25b39cb4e5_42]
example : tierCheck_cd25b39cb4e5_42 true true "卫生和计划生育行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_cd25b39cb4e5_42 true true "卫生和计划生育行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_cd25b39cb4e5_42 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_cd25b39cb4e5_42 true false "卫生和计划生育行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十条（节选）　县级以上公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_e4fbd3fe73ca_10 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e4fbd3fe73ca_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e4fbd3fe73ca_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e4fbd3fe73ca_10]
example : tierCheck_e4fbd3fe73ca_10 true true "公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e4fbd3fe73ca_10 true true "公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e4fbd3fe73ca_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e4fbd3fe73ca_10 true false "公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十三条（节选）　县级以上人民政府计量行政管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_8f2b8b2069c3_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府计量行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8f2b8b2069c3_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8f2b8b2069c3_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府计量行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8f2b8b2069c3_23]
example : tierCheck_8f2b8b2069c3_23 true true "人民政府计量行政管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8f2b8b2069c3_23 true true "人民政府计量行政管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8f2b8b2069c3_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8f2b8b2069c3_23 true false "人民政府计量行政管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十八条（节选）　县级以上人民政府有关部门
县级以上地方机关的种类和层级
-/
def tierCheck_28b65dc24aef_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_28b65dc24aef_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_28b65dc24aef_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_28b65dc24aef_38]
example : tierCheck_28b65dc24aef_38 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_28b65dc24aef_38 true true "人民政府有关部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_28b65dc24aef_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_28b65dc24aef_38 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
