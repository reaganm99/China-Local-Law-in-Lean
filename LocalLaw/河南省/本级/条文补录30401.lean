import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第六条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_8fdd60fcc0de_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_8fdd60fcc0de_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8fdd60fcc0de_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_8fdd60fcc0de_6]
example : tierCheck_8fdd60fcc0de_6 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_8fdd60fcc0de_6 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8fdd60fcc0de_6 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_8fdd60fcc0de_6 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_43f39eac41b4_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_43f39eac41b4_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_43f39eac41b4_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_43f39eac41b4_44]
example : tierCheck_43f39eac41b4_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_43f39eac41b4_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_43f39eac41b4_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_43f39eac41b4_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_8de74ae6bae2_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8de74ae6bae2_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8de74ae6bae2_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8de74ae6bae2_8]
example : tierCheck_8de74ae6bae2_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8de74ae6bae2_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8de74ae6bae2_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8de74ae6bae2_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7cfaf9c5b680_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7cfaf9c5b680_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7cfaf9c5b680_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7cfaf9c5b680_18]
example : tierCheck_7cfaf9c5b680_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7cfaf9c5b680_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7cfaf9c5b680_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7cfaf9c5b680_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_7cfaf9c5b680_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7cfaf9c5b680_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7cfaf9c5b680_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7cfaf9c5b680_19]
example : tierCheck_7cfaf9c5b680_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7cfaf9c5b680_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7cfaf9c5b680_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7cfaf9c5b680_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十四条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_139da42093eb_14 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_139da42093eb_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_139da42093eb_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_139da42093eb_14]
example : tierCheck_139da42093eb_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_139da42093eb_14 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_139da42093eb_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_139da42093eb_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第四条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_62eec632d8a4_4 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_62eec632d8a4_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_62eec632d8a4_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_62eec632d8a4_4]
example : tierCheck_62eec632d8a4_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_62eec632d8a4_4 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_62eec632d8a4_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_62eec632d8a4_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
