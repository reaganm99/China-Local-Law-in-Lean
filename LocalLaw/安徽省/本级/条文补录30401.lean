import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7e7f5cd456b2_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7e7f5cd456b2_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7e7f5cd456b2_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7e7f5cd456b2_18]
example : tierCheck_7e7f5cd456b2_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7e7f5cd456b2_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7e7f5cd456b2_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7e7f5cd456b2_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三十六条（节选）　上一级人民政府
上一级机关与直接上级的匹配
-/
def tierCheck_41386f0ad75b_36 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ directSuperior = some tier)
theorem rule_41386f0ad75b_36 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_41386f0ad75b_36 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ directSuperior = some tier := by
  simp [tierCheck_41386f0ad75b_36]
example : tierCheck_41386f0ad75b_36 true true "人民政府" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_41386f0ad75b_36 true true "人民政府" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_41386f0ad75b_36 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_41386f0ad75b_36 true false "人民政府" "地级" "县级" (some "地级") = false := by decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第三条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_ae8044a84025_3 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_ae8044a84025_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ae8044a84025_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_ae8044a84025_3]
example : tierCheck_ae8044a84025_3 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ae8044a84025_3 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_ae8044a84025_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ae8044a84025_3 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第十一条（节选）　本级监察委员会
本级机关与本地层级的匹配
-/
def tierCheck_9f16616b1ed6_11 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "监察委员会" ∧ tier = reference)
theorem rule_9f16616b1ed6_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9f16616b1ed6_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "监察委员会" ∧ tier = reference := by
  simp [tierCheck_9f16616b1ed6_11]
example : tierCheck_9f16616b1ed6_11 true true "监察委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9f16616b1ed6_11 true true "监察委员会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_9f16616b1ed6_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9f16616b1ed6_11 true false "监察委员会" "县级" "县级" (some "地级") = false := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ef072dd92fd9_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ef072dd92fd9_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ef072dd92fd9_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ef072dd92fd9_22]
example : tierCheck_ef072dd92fd9_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ef072dd92fd9_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ef072dd92fd9_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ef072dd92fd9_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第三十五条（节选）　县级以上人民政府野生动物保护主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ef072dd92fd9_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府野生动物保护主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ef072dd92fd9_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ef072dd92fd9_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府野生动物保护主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ef072dd92fd9_35]
example : tierCheck_ef072dd92fd9_35 true true "人民政府野生动物保护主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ef072dd92fd9_35 true true "人民政府野生动物保护主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ef072dd92fd9_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ef072dd92fd9_35 true false "人民政府野生动物保护主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十四条（节选）　县级以上人民政府财政部门
县级以上地方机关的种类和层级
-/
def tierCheck_375558b297a5_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府财政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_375558b297a5_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_375558b297a5_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府财政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_375558b297a5_24]
example : tierCheck_375558b297a5_24 true true "人民政府财政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_375558b297a5_24 true true "人民政府财政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_375558b297a5_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_375558b297a5_24 true false "人民政府财政部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
