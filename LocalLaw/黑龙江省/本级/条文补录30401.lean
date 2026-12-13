import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第二十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_4291c2ce2b84_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4291c2ce2b84_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4291c2ce2b84_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4291c2ce2b84_21]
example : tierCheck_4291c2ce2b84_21 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4291c2ce2b84_21 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_21 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第二十五条（节选）　县级以上人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_4291c2ce2b84_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4291c2ce2b84_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4291c2ce2b84_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4291c2ce2b84_25]
example : tierCheck_4291c2ce2b84_25 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4291c2ce2b84_25 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_25 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第二十九条（节选）　县级以上人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_4291c2ce2b84_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4291c2ce2b84_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4291c2ce2b84_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4291c2ce2b84_29]
example : tierCheck_4291c2ce2b84_29 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4291c2ce2b84_29 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4291c2ce2b84_29 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十三条（节选）　同级农村合作经济经营管理部门
同级机关与参照层级的匹配
-/
def tierCheck_0df572eb6a0a_23 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "农村合作经济经营管理部门" ∧ tier = reference)
theorem rule_0df572eb6a0a_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0df572eb6a0a_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "农村合作经济经营管理部门" ∧ tier = reference := by
  simp [tierCheck_0df572eb6a0a_23]
example : tierCheck_0df572eb6a0a_23 true true "农村合作经济经营管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0df572eb6a0a_23 true true "农村合作经济经营管理部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_0df572eb6a0a_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0df572eb6a0a_23 true false "农村合作经济经营管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d327951cded6_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d327951cded6_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d327951cded6_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d327951cded6_16]
example : tierCheck_d327951cded6_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d327951cded6_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d327951cded6_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d327951cded6_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十二条（节选）　本级主持选举工作机构
本级机关与本地层级的匹配
-/
def tierCheck_187968d4aeae_52 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "主持选举工作机构" ∧ tier = reference)
theorem rule_187968d4aeae_52 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_187968d4aeae_52 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "主持选举工作机构" ∧ tier = reference := by
  simp [tierCheck_187968d4aeae_52]
example : tierCheck_187968d4aeae_52 true true "主持选举工作机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_187968d4aeae_52 true true "主持选举工作机构" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_187968d4aeae_52 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_187968d4aeae_52 true false "主持选举工作机构" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_3cb78e362f64_4 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_3cb78e362f64_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3cb78e362f64_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_3cb78e362f64_4]
example : tierCheck_3cb78e362f64_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3cb78e362f64_4 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_3cb78e362f64_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3cb78e362f64_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十一条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_4c1bc09cc0a7_11 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_4c1bc09cc0a7_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4c1bc09cc0a7_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_4c1bc09cc0a7_11]
example : tierCheck_4c1bc09cc0a7_11 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4c1bc09cc0a7_11 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_4c1bc09cc0a7_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4c1bc09cc0a7_11 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十四条（节选）　县级以上气象主管机构
县级以上地方机关的种类和层级
-/
def tierCheck_7e0b5c96dda3_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7e0b5c96dda3_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7e0b5c96dda3_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7e0b5c96dda3_24]
example : tierCheck_7e0b5c96dda3_24 true true "气象主管机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7e0b5c96dda3_24 true true "气象主管机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7e0b5c96dda3_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7e0b5c96dda3_24 true false "气象主管机构" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第九条（节选）　县级以上地方人民政府审计机关
县级以上地方机关的种类和层级
-/
def tierCheck_b8b5bce993c6_9 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府审计机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b8b5bce993c6_9 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b8b5bce993c6_9 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府审计机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b8b5bce993c6_9]
example : tierCheck_b8b5bce993c6_9 true true "人民政府审计机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b8b5bce993c6_9 true true "人民政府审计机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b8b5bce993c6_9 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b8b5bce993c6_9 true false "人民政府审计机关" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十五条（节选）　县级以上卫生和计划生育行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_2faecfb8e650_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2faecfb8e650_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2faecfb8e650_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2faecfb8e650_35]
example : tierCheck_2faecfb8e650_35 true true "卫生和计划生育行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2faecfb8e650_35 true true "卫生和计划生育行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2faecfb8e650_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2faecfb8e650_35 true false "卫生和计划生育行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十条（节选）　县级以上气象主管机构
县级以上地方机关的种类和层级
-/
def tierCheck_4d08e0b01843_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4d08e0b01843_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4d08e0b01843_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "气象主管机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4d08e0b01843_30]
example : tierCheck_4d08e0b01843_30 true true "气象主管机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4d08e0b01843_30 true true "气象主管机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4d08e0b01843_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4d08e0b01843_30 true false "气象主管机构" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十八条（节选）　县级以上卫生和计划生育行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_0bad8bc0616e_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0bad8bc0616e_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0bad8bc0616e_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生和计划生育行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0bad8bc0616e_28]
example : tierCheck_0bad8bc0616e_28 true true "卫生和计划生育行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0bad8bc0616e_28 true true "卫生和计划生育行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0bad8bc0616e_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0bad8bc0616e_28 true false "卫生和计划生育行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_bfb2189f743e_43 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_bfb2189f743e_43 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bfb2189f743e_43 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_bfb2189f743e_43]
example : tierCheck_bfb2189f743e_43 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_bfb2189f743e_43 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_bfb2189f743e_43 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bfb2189f743e_43 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
