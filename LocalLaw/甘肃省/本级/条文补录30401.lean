import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_67c369af68a3_53 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_67c369af68a3_53 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_67c369af68a3_53 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_67c369af68a3_53]
example : tierCheck_67c369af68a3_53 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_67c369af68a3_53 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_67c369af68a3_53 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_67c369af68a3_53 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第六十一条（节选）　县级以上人民政府有关部门
县级以上地方机关的种类和层级
-/
def tierCheck_8feb23118829_61 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8feb23118829_61 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8feb23118829_61 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8feb23118829_61]
example : tierCheck_8feb23118829_61 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8feb23118829_61 true true "人民政府有关部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8feb23118829_61 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8feb23118829_61 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十三条（节选）　县级以上各级人民代表大会
县级以上地方机关的种类和层级
-/
def tierCheck_c41837ddbaee_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c41837ddbaee_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c41837ddbaee_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c41837ddbaee_23]
example : tierCheck_c41837ddbaee_23 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c41837ddbaee_23 true true "人民代表大会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c41837ddbaee_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c41837ddbaee_23 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_32cd9c7b7453_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_32cd9c7b7453_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_32cd9c7b7453_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_32cd9c7b7453_15]
example : tierCheck_32cd9c7b7453_15 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_32cd9c7b7453_15 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_32cd9c7b7453_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_32cd9c7b7453_15 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十条（节选）　县级以上林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_633c78c6f876_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_633c78c6f876_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_633c78c6f876_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_633c78c6f876_20]
example : tierCheck_633c78c6f876_20 true true "林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_633c78c6f876_20 true true "林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_633c78c6f876_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_633c78c6f876_20 true false "林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_341d47226214_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_341d47226214_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_341d47226214_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_341d47226214_21]
example : tierCheck_341d47226214_21 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_341d47226214_21 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_21 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_341d47226214_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_341d47226214_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_341d47226214_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_341d47226214_32]
example : tierCheck_341d47226214_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_341d47226214_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_341d47226214_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_341d47226214_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_341d47226214_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_341d47226214_47]
example : tierCheck_341d47226214_47 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_341d47226214_47 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_341d47226214_47 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7f384622ee36_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7f384622ee36_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7f384622ee36_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7f384622ee36_28]
example : tierCheck_7f384622ee36_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7f384622ee36_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7f384622ee36_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7f384622ee36_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八十三条（节选）　本级公安机关
本级机关与本地层级的匹配
-/
def tierCheck_00d78b626194_83 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ tier = reference)
theorem rule_00d78b626194_83 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_00d78b626194_83 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ tier = reference := by
  simp [tierCheck_00d78b626194_83]
example : tierCheck_00d78b626194_83 true true "公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_00d78b626194_83 true true "公安机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_00d78b626194_83 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_00d78b626194_83 true false "公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_56fc0a052800_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_56fc0a052800_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_56fc0a052800_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_56fc0a052800_12]
example : tierCheck_56fc0a052800_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_56fc0a052800_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_56fc0a052800_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_56fc0a052800_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_56fc0a052800_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_56fc0a052800_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_56fc0a052800_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_56fc0a052800_23]
example : tierCheck_56fc0a052800_23 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_56fc0a052800_23 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_56fc0a052800_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_56fc0a052800_23 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
