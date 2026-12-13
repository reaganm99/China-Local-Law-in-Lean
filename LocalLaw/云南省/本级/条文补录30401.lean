import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十五条（节选）　县级以上人民政府口岸主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_0d599cdc0152_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府口岸主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0d599cdc0152_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0d599cdc0152_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府口岸主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0d599cdc0152_15]
example : tierCheck_0d599cdc0152_15 true true "人民政府口岸主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0d599cdc0152_15 true true "人民政府口岸主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0d599cdc0152_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0d599cdc0152_15 true false "人民政府口岸主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第二十六条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_82e591382a37_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_82e591382a37_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_82e591382a37_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_82e591382a37_26]
example : tierCheck_82e591382a37_26 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_82e591382a37_26 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_82e591382a37_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_82e591382a37_26 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第六条（节选）　县级以上人民政府水行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_edc736bcaab6_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_edc736bcaab6_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_edc736bcaab6_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府水行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_edc736bcaab6_6]
example : tierCheck_edc736bcaab6_6 true true "人民政府水行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_edc736bcaab6_6 true true "人民政府水行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_edc736bcaab6_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_edc736bcaab6_6 true false "人民政府水行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_4cf538d97d2c_10 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_4cf538d97d2c_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4cf538d97d2c_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_4cf538d97d2c_10]
example : tierCheck_4cf538d97d2c_10 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4cf538d97d2c_10 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_4cf538d97d2c_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4cf538d97d2c_10 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十八条（节选）　县级以上林业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_92400f06f3dc_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "林业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_92400f06f3dc_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_92400f06f3dc_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "林业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_92400f06f3dc_18]
example : tierCheck_92400f06f3dc_18 true true "林业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_92400f06f3dc_18 true true "林业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_92400f06f3dc_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_92400f06f3dc_18 true false "林业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_8c9a3280ebba_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8c9a3280ebba_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8c9a3280ebba_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8c9a3280ebba_5]
example : tierCheck_8c9a3280ebba_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8c9a3280ebba_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8c9a3280ebba_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8c9a3280ebba_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
