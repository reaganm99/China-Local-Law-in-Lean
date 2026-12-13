import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e58606bd90ad_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e58606bd90ad_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e58606bd90ad_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e58606bd90ad_7]
example : tierCheck_e58606bd90ad_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e58606bd90ad_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e58606bd90ad_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e58606bd90ad_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e58606bd90ad_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e58606bd90ad_11]
example : tierCheck_e58606bd90ad_11 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e58606bd90ad_11 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_11 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e58606bd90ad_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e58606bd90ad_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e58606bd90ad_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e58606bd90ad_22]
example : tierCheck_e58606bd90ad_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e58606bd90ad_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e58606bd90ad_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e58606bd90ad_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e58606bd90ad_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e58606bd90ad_24]
example : tierCheck_e58606bd90ad_24 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e58606bd90ad_24 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e58606bd90ad_24 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_18edefbcb7cf_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_18edefbcb7cf_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_18edefbcb7cf_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_18edefbcb7cf_21]
example : tierCheck_18edefbcb7cf_21 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_18edefbcb7cf_21 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_18edefbcb7cf_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_18edefbcb7cf_21 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_476f89d34f92_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_476f89d34f92_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_476f89d34f92_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_476f89d34f92_38]
example : tierCheck_476f89d34f92_38 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_476f89d34f92_38 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_476f89d34f92_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_476f89d34f92_38 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
