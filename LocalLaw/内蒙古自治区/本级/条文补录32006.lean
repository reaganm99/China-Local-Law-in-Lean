import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第七条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_7]
example : tierCheck_12c85ed2d521_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十五条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_25]
example : tierCheck_12c85ed2d521_25 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_25 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_25 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十三条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_33 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_33]
example : tierCheck_12c85ed2d521_33 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_33 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_33 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十五条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_35]
example : tierCheck_12c85ed2d521_35 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_35 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_35 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十七条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_37]
example : tierCheck_12c85ed2d521_37 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_37 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_37 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第四十条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_12c85ed2d521_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_12c85ed2d521_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_12c85ed2d521_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_12c85ed2d521_40]
example : tierCheck_12c85ed2d521_40 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_12c85ed2d521_40 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_12c85ed2d521_40 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第四条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ea174deb3c7_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ea174deb3c7_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ea174deb3c7_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ea174deb3c7_4]
example : tierCheck_1ea174deb3c7_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ea174deb3c7_4 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第六条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ea174deb3c7_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ea174deb3c7_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ea174deb3c7_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ea174deb3c7_6]
example : tierCheck_1ea174deb3c7_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ea174deb3c7_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十三条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ea174deb3c7_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ea174deb3c7_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ea174deb3c7_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ea174deb3c7_13]
example : tierCheck_1ea174deb3c7_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ea174deb3c7_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十条（节选）　旗县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ea174deb3c7_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ea174deb3c7_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ea174deb3c7_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ea174deb3c7_30]
example : tierCheck_1ea174deb3c7_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ea174deb3c7_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ea174deb3c7_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
