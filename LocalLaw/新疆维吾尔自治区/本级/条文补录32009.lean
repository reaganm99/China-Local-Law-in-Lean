import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_53433dbe71d5_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_53433dbe71d5_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_53433dbe71d5_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_53433dbe71d5_8]
example : tierCheck_53433dbe71d5_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_53433dbe71d5_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_53433dbe71d5_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_53433dbe71d5_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_5696afbbb09f_10 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5696afbbb09f_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5696afbbb09f_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5696afbbb09f_10]
example : tierCheck_5696afbbb09f_10 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5696afbbb09f_10 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_10 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_5696afbbb09f_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5696afbbb09f_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5696afbbb09f_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5696afbbb09f_30]
example : tierCheck_5696afbbb09f_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5696afbbb09f_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_5696afbbb09f_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5696afbbb09f_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5696afbbb09f_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5696afbbb09f_31]
example : tierCheck_5696afbbb09f_31 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5696afbbb09f_31 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5696afbbb09f_31 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e68acf1bd3be_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e68acf1bd3be_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e68acf1bd3be_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e68acf1bd3be_25]
example : tierCheck_e68acf1bd3be_25 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e68acf1bd3be_25 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_25 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e68acf1bd3be_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e68acf1bd3be_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e68acf1bd3be_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e68acf1bd3be_44]
example : tierCheck_e68acf1bd3be_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e68acf1bd3be_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e68acf1bd3be_48 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e68acf1bd3be_48 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e68acf1bd3be_48 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e68acf1bd3be_48]
example : tierCheck_e68acf1bd3be_48 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e68acf1bd3be_48 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_48 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e68acf1bd3be_48 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_b385f943b587_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b385f943b587_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b385f943b587_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b385f943b587_14]
example : tierCheck_b385f943b587_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b385f943b587_14 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b385f943b587_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b385f943b587_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
