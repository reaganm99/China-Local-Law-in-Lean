import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十七条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_5ece0de69ede_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5ece0de69ede_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5ece0de69ede_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5ece0de69ede_47]
example : tierCheck_5ece0de69ede_47 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5ece0de69ede_47 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5ece0de69ede_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5ece0de69ede_47 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十六条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d67b3554f5c8_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d67b3554f5c8_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d67b3554f5c8_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d67b3554f5c8_16]
example : tierCheck_d67b3554f5c8_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d67b3554f5c8_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d67b3554f5c8_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d67b3554f5c8_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第六条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0900a18a86fb_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0900a18a86fb_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0900a18a86fb_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0900a18a86fb_6]
example : tierCheck_0900a18a86fb_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0900a18a86fb_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0900a18a86fb_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0900a18a86fb_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十七条（节选）　旗县级以上人民政府林业草原行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_f312c8f03281_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业草原行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f312c8f03281_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f312c8f03281_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业草原行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f312c8f03281_17]
example : tierCheck_f312c8f03281_17 true true "人民政府林业草原行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f312c8f03281_17 true true "人民政府林业草原行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f312c8f03281_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f312c8f03281_17 true false "人民政府林业草原行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十九条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_af4a7468d5b3_19 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_af4a7468d5b3_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_af4a7468d5b3_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_af4a7468d5b3_19]
example : tierCheck_af4a7468d5b3_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_af4a7468d5b3_19 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_af4a7468d5b3_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_af4a7468d5b3_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十一条（节选）　旗县级以上人民政府农牧主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_d307f81e550e_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农牧主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d307f81e550e_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d307f81e550e_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农牧主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d307f81e550e_21]
example : tierCheck_d307f81e550e_21 true true "人民政府农牧主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d307f81e550e_21 true true "人民政府农牧主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d307f81e550e_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d307f81e550e_21 true false "人民政府农牧主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十九条（节选）　旗县级以上人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_ebdd3694c9a4_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ebdd3694c9a4_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ebdd3694c9a4_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ebdd3694c9a4_19]
example : tierCheck_ebdd3694c9a4_19 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ebdd3694c9a4_19 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ebdd3694c9a4_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ebdd3694c9a4_19 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
