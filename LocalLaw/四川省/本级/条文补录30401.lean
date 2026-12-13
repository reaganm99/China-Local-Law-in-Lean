import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_971ca9ff90e5_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_971ca9ff90e5_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_971ca9ff90e5_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_971ca9ff90e5_3]
example : tierCheck_971ca9ff90e5_3 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_971ca9ff90e5_3 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_971ca9ff90e5_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_971ca9ff90e5_3 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十二条（节选）　县级以上地方人民政府兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_971ca9ff90e5_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_971ca9ff90e5_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_971ca9ff90e5_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_971ca9ff90e5_12]
example : tierCheck_971ca9ff90e5_12 true true "人民政府兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_971ca9ff90e5_12 true true "人民政府兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_971ca9ff90e5_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_971ca9ff90e5_12 true false "人民政府兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十四条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_9e9f764b8b56_54 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_9e9f764b8b56_54 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9e9f764b8b56_54 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_9e9f764b8b56_54]
example : tierCheck_9e9f764b8b56_54 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9e9f764b8b56_54 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_9e9f764b8b56_54 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9e9f764b8b56_54 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十八条（节选）　县级以上地方各级人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_7247cfc6f78e_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7247cfc6f78e_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7247cfc6f78e_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7247cfc6f78e_28]
example : tierCheck_7247cfc6f78e_28 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7247cfc6f78e_28 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7247cfc6f78e_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7247cfc6f78e_28 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第七十四条（节选）　县级以上地方人民政府交通运输主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_2776517efd7d_74 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2776517efd7d_74 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2776517efd7d_74 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2776517efd7d_74]
example : tierCheck_2776517efd7d_74 true true "人民政府交通运输主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2776517efd7d_74 true true "人民政府交通运输主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2776517efd7d_74 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2776517efd7d_74 true false "人民政府交通运输主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三十三条（节选）　本级公共就业创业服务管理机构
本级机关与本地层级的匹配
-/
def tierCheck_d6911ad3f3a7_33 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公共就业创业服务管理机构" ∧ tier = reference)
theorem rule_d6911ad3f3a7_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d6911ad3f3a7_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公共就业创业服务管理机构" ∧ tier = reference := by
  simp [tierCheck_d6911ad3f3a7_33]
example : tierCheck_d6911ad3f3a7_33 true true "公共就业创业服务管理机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d6911ad3f3a7_33 true true "公共就业创业服务管理机构" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_d6911ad3f3a7_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d6911ad3f3a7_33 true false "公共就业创业服务管理机构" "县级" "县级" (some "地级") = false := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第六条（节选）　县级以上地方各级人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_f870708159c4_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f870708159c4_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f870708159c4_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f870708159c4_6]
example : tierCheck_f870708159c4_6 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f870708159c4_6 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f870708159c4_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f870708159c4_6 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十六条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_1efee7485f97_26 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_1efee7485f97_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1efee7485f97_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_1efee7485f97_26]
example : tierCheck_1efee7485f97_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1efee7485f97_26 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_1efee7485f97_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1efee7485f97_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十五条（节选）　县级以上地方各级人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1cce285f864f_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1cce285f864f_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1cce285f864f_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1cce285f864f_35]
example : tierCheck_1cce285f864f_35 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1cce285f864f_35 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1cce285f864f_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1cce285f864f_35 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
