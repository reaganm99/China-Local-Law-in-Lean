import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_e6db9c955604_20 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_e6db9c955604_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e6db9c955604_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_e6db9c955604_20]
example : tierCheck_e6db9c955604_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e6db9c955604_20 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_e6db9c955604_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e6db9c955604_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第四条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_3a2385d78f22_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3a2385d78f22_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3a2385d78f22_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3a2385d78f22_4]
example : tierCheck_3a2385d78f22_4 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3a2385d78f22_4 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3a2385d78f22_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3a2385d78f22_4 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第九条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_3a2385d78f22_9 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3a2385d78f22_9 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3a2385d78f22_9 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3a2385d78f22_9]
example : tierCheck_3a2385d78f22_9 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3a2385d78f22_9 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3a2385d78f22_9 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3a2385d78f22_9 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第四十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_b7359f663cf3_48 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b7359f663cf3_48 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b7359f663cf3_48 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b7359f663cf3_48]
example : tierCheck_b7359f663cf3_48 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b7359f663cf3_48 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b7359f663cf3_48 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b7359f663cf3_48 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
