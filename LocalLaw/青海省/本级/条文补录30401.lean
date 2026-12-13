import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十六条（节选）　县级以上人民政府有关行政管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_4ca40e61779d_36 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4ca40e61779d_36 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4ca40e61779d_36 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关行政管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4ca40e61779d_36]
example : tierCheck_4ca40e61779d_36 true true "人民政府有关行政管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4ca40e61779d_36 true true "人民政府有关行政管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4ca40e61779d_36 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4ca40e61779d_36 true false "人民政府有关行政管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第四十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a8c0584e3717_41 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a8c0584e3717_41 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a8c0584e3717_41 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a8c0584e3717_41]
example : tierCheck_a8c0584e3717_41 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a8c0584e3717_41 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a8c0584e3717_41 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a8c0584e3717_41 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第六条（节选）　县级以上人民政府动物卫生监督机构
县级以上地方机关的种类和层级
-/
def tierCheck_00325e101a4f_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府动物卫生监督机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_00325e101a4f_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_00325e101a4f_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府动物卫生监督机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_00325e101a4f_6]
example : tierCheck_00325e101a4f_6 true true "人民政府动物卫生监督机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_00325e101a4f_6 true true "人民政府动物卫生监督机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_6 true false "人民政府动物卫生监督机构" "县级" "县级" (some "地级") = false := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_00325e101a4f_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_00325e101a4f_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_00325e101a4f_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_00325e101a4f_7]
example : tierCheck_00325e101a4f_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_00325e101a4f_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_00325e101a4f_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_00325e101a4f_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_00325e101a4f_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_00325e101a4f_22]
example : tierCheck_00325e101a4f_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_00325e101a4f_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_00325e101a4f_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_b29b9a103b77_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b29b9a103b77_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b29b9a103b77_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b29b9a103b77_24]
example : tierCheck_b29b9a103b77_24 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b29b9a103b77_24 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b29b9a103b77_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b29b9a103b77_24 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第六条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_29cdf146ee94_6 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_29cdf146ee94_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_29cdf146ee94_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_29cdf146ee94_6]
example : tierCheck_29cdf146ee94_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_29cdf146ee94_6 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_29cdf146ee94_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_29cdf146ee94_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_47495c5b81e5_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_47495c5b81e5_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_47495c5b81e5_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_47495c5b81e5_5]
example : tierCheck_47495c5b81e5_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_47495c5b81e5_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_47495c5b81e5_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_47495c5b81e5_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第三十九条（节选）　县级以上人民政府交通运输主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_673cae17021f_39 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_673cae17021f_39 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_673cae17021f_39 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_673cae17021f_39]
example : tierCheck_673cae17021f_39 true true "人民政府交通运输主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_673cae17021f_39 true true "人民政府交通运输主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_673cae17021f_39 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_673cae17021f_39 true false "人民政府交通运输主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十五条（节选）　县级以上人民政府地质矿产主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_06a1ef19c08b_55 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府地质矿产主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_06a1ef19c08b_55 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_06a1ef19c08b_55 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府地质矿产主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_06a1ef19c08b_55]
example : tierCheck_06a1ef19c08b_55 true true "人民政府地质矿产主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_06a1ef19c08b_55 true true "人民政府地质矿产主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_06a1ef19c08b_55 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_06a1ef19c08b_55 true false "人民政府地质矿产主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0ae117306670_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0ae117306670_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0ae117306670_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0ae117306670_23]
example : tierCheck_0ae117306670_23 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0ae117306670_23 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0ae117306670_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0ae117306670_23 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第六条（节选）　县级以上地震工作主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_53400582515a_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_53400582515a_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_53400582515a_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "地震工作主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_53400582515a_6]
example : tierCheck_53400582515a_6 true true "地震工作主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_53400582515a_6 true true "地震工作主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_53400582515a_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_53400582515a_6 true false "地震工作主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
