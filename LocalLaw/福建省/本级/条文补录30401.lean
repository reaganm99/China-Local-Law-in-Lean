import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第六条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1a48c0d79d73_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1a48c0d79d73_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1a48c0d79d73_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1a48c0d79d73_6]
example : tierCheck_1a48c0d79d73_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1a48c0d79d73_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1a48c0d79d73_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1a48c0d79d73_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十九条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1a48c0d79d73_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1a48c0d79d73_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1a48c0d79d73_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1a48c0d79d73_19]
example : tierCheck_1a48c0d79d73_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1a48c0d79d73_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1a48c0d79d73_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1a48c0d79d73_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十二条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_cb1dedc137d1_22 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_cb1dedc137d1_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_cb1dedc137d1_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_cb1dedc137d1_22]
example : tierCheck_cb1dedc137d1_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_cb1dedc137d1_22 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_cb1dedc137d1_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_cb1dedc137d1_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十一条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_189e56389d61_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_189e56389d61_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_189e56389d61_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_189e56389d61_11]
example : tierCheck_189e56389d61_11 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_189e56389d61_11 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_189e56389d61_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_189e56389d61_11 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十一条（节选）　县级以上地方人民政府国有资产监督管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_adacbab48a8b_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府国有资产监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_adacbab48a8b_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_adacbab48a8b_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府国有资产监督管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_adacbab48a8b_11]
example : tierCheck_adacbab48a8b_11 true true "人民政府国有资产监督管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_adacbab48a8b_11 true true "人民政府国有资产监督管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_adacbab48a8b_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_adacbab48a8b_11 true false "人民政府国有资产监督管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十条（节选）　本级人大常委会
本级机关与本地层级的匹配
-/
def tierCheck_74d45ed4ac3e_20 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人大常委会" ∧ tier = reference)
theorem rule_74d45ed4ac3e_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_74d45ed4ac3e_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人大常委会" ∧ tier = reference := by
  simp [tierCheck_74d45ed4ac3e_20]
example : tierCheck_74d45ed4ac3e_20 true true "人大常委会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_74d45ed4ac3e_20 true true "人大常委会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_74d45ed4ac3e_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_74d45ed4ac3e_20 true false "人大常委会" "县级" "县级" (some "地级") = false := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十九条（节选）　本级土地管理部门
本级机关与本地层级的匹配
-/
def tierCheck_358088361cfc_19 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "土地管理部门" ∧ tier = reference)
theorem rule_358088361cfc_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_358088361cfc_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "土地管理部门" ∧ tier = reference := by
  simp [tierCheck_358088361cfc_19]
example : tierCheck_358088361cfc_19 true true "土地管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_358088361cfc_19 true true "土地管理部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_358088361cfc_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_358088361cfc_19 true false "土地管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第六十八条（节选）　县级以上地方人民政府城乡供水主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_0188c5294eeb_68 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府城乡供水主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0188c5294eeb_68 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0188c5294eeb_68 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府城乡供水主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0188c5294eeb_68]
example : tierCheck_0188c5294eeb_68 true true "人民政府城乡供水主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0188c5294eeb_68 true true "人民政府城乡供水主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0188c5294eeb_68 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0188c5294eeb_68 true false "人民政府城乡供水主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十四条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_50df47bf24e8_54 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_50df47bf24e8_54 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_50df47bf24e8_54 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_50df47bf24e8_54]
example : tierCheck_50df47bf24e8_54 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_50df47bf24e8_54 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_50df47bf24e8_54 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_50df47bf24e8_54 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第五十三条（节选）　县级以上地方人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_cdf282c000bd_53 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_cdf282c000bd_53 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_cdf282c000bd_53 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_cdf282c000bd_53]
example : tierCheck_cdf282c000bd_53 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_cdf282c000bd_53 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_cdf282c000bd_53 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_cdf282c000bd_53 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十二条（节选）　县级以上地方人民政府交通运输主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_c69bb6a47609_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c69bb6a47609_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c69bb6a47609_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c69bb6a47609_32]
example : tierCheck_c69bb6a47609_32 true true "人民政府交通运输主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c69bb6a47609_32 true true "人民政府交通运输主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c69bb6a47609_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c69bb6a47609_32 true false "人民政府交通运输主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
