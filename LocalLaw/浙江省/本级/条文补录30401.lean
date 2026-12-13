import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_741d521c1464_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_741d521c1464_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_741d521c1464_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_741d521c1464_20]
example : tierCheck_741d521c1464_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_741d521c1464_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_741d521c1464_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_741d521c1464_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_9948e00ffb02_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9948e00ffb02_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9948e00ffb02_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9948e00ffb02_11]
example : tierCheck_9948e00ffb02_11 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9948e00ffb02_11 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9948e00ffb02_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9948e00ffb02_11 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_2e8ccd247d08_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2e8ccd247d08_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2e8ccd247d08_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2e8ccd247d08_12]
example : tierCheck_2e8ccd247d08_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2e8ccd247d08_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2e8ccd247d08_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2e8ccd247d08_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十二条（节选）　本级土地管理部门
本级机关与本地层级的匹配
-/
def tierCheck_148161758c79_22 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "土地管理部门" ∧ tier = reference)
theorem rule_148161758c79_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_148161758c79_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "土地管理部门" ∧ tier = reference := by
  simp [tierCheck_148161758c79_22]
example : tierCheck_148161758c79_22 true true "土地管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_148161758c79_22 true true "土地管理部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_148161758c79_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_148161758c79_22 true false "土地管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第八条（节选）　本级人民代表大会常务委员会
本级机关与本地层级的匹配
-/
def tierCheck_476f77a6b93b_8 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier = reference)
theorem rule_476f77a6b93b_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_476f77a6b93b_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier = reference := by
  simp [tierCheck_476f77a6b93b_8]
example : tierCheck_476f77a6b93b_8 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_476f77a6b93b_8 true true "人民代表大会常务委员会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_476f77a6b93b_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_476f77a6b93b_8 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十四条（节选）　县级以上人民政府文物行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_50e39c7537f2_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府文物行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_50e39c7537f2_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_50e39c7537f2_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府文物行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_50e39c7537f2_14]
example : tierCheck_50e39c7537f2_14 true true "人民政府文物行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_50e39c7537f2_14 true true "人民政府文物行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_50e39c7537f2_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_50e39c7537f2_14 true false "人民政府文物行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第四十三条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_0a37f9b61e1a_43 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0a37f9b61e1a_43 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0a37f9b61e1a_43 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0a37f9b61e1a_43]
example : tierCheck_0a37f9b61e1a_43 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0a37f9b61e1a_43 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0a37f9b61e1a_43 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0a37f9b61e1a_43 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_f995474ca4e9_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f995474ca4e9_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f995474ca4e9_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f995474ca4e9_20]
example : tierCheck_f995474ca4e9_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f995474ca4e9_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f995474ca4e9_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f995474ca4e9_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_f99aa438d81a_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f99aa438d81a_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f99aa438d81a_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f99aa438d81a_18]
example : tierCheck_f99aa438d81a_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f99aa438d81a_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f99aa438d81a_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f99aa438d81a_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第七十四条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_84498656d85e_74 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_84498656d85e_74 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_84498656d85e_74 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_84498656d85e_74]
example : tierCheck_84498656d85e_74 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_84498656d85e_74 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_84498656d85e_74 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_84498656d85e_74 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十七条（节选）　县级以上人民政府粮食行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_eb63b04da706_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府粮食行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eb63b04da706_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eb63b04da706_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府粮食行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eb63b04da706_27]
example : tierCheck_eb63b04da706_27 true true "人民政府粮食行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eb63b04da706_27 true true "人民政府粮食行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eb63b04da706_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eb63b04da706_27 true false "人民政府粮食行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_66259d4643ca_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_66259d4643ca_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_66259d4643ca_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_66259d4643ca_25]
example : tierCheck_66259d4643ca_25 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_66259d4643ca_25 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_66259d4643ca_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_66259d4643ca_25 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十八条（节选）　县级以上人民政府卫生健康主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_c27d52a2c860_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c27d52a2c860_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c27d52a2c860_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c27d52a2c860_38]
example : tierCheck_c27d52a2c860_38 true true "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c27d52a2c860_38 true true "人民政府卫生健康主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c27d52a2c860_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c27d52a2c860_38 true false "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十一条（节选）　县级以上人民政府地震工作主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_3c5f1e60fb23_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3c5f1e60fb23_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3c5f1e60fb23_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3c5f1e60fb23_11]
example : tierCheck_3c5f1e60fb23_11 true true "人民政府地震工作主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3c5f1e60fb23_11 true true "人民政府地震工作主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3c5f1e60fb23_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3c5f1e60fb23_11 true false "人民政府地震工作主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
