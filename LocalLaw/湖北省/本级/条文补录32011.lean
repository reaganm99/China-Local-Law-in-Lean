import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三条（节选）　县级以上各级人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fdfd2162f3a1_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fdfd2162f3a1_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fdfd2162f3a1_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fdfd2162f3a1_3]
example : tierCheck_fdfd2162f3a1_3 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fdfd2162f3a1_3 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_3 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fdfd2162f3a1_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fdfd2162f3a1_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fdfd2162f3a1_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fdfd2162f3a1_7]
example : tierCheck_fdfd2162f3a1_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fdfd2162f3a1_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fdfd2162f3a1_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fdfd2162f3a1_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fdfd2162f3a1_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fdfd2162f3a1_27]
example : tierCheck_fdfd2162f3a1_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fdfd2162f3a1_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fdfd2162f3a1_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_34a2ba448c9c_42 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_34a2ba448c9c_42 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_34a2ba448c9c_42 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_34a2ba448c9c_42]
example : tierCheck_34a2ba448c9c_42 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_34a2ba448c9c_42 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_34a2ba448c9c_42 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_34a2ba448c9c_42 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_34a2ba448c9c_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_34a2ba448c9c_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_34a2ba448c9c_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_34a2ba448c9c_44]
example : tierCheck_34a2ba448c9c_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_34a2ba448c9c_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_34a2ba448c9c_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_34a2ba448c9c_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0a42eeb04ecb_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0a42eeb04ecb_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0a42eeb04ecb_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0a42eeb04ecb_7]
example : tierCheck_0a42eeb04ecb_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0a42eeb04ecb_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0a42eeb04ecb_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0a42eeb04ecb_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0a42eeb04ecb_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0a42eeb04ecb_20]
example : tierCheck_0a42eeb04ecb_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0a42eeb04ecb_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0a42eeb04ecb_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0a42eeb04ecb_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0a42eeb04ecb_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0a42eeb04ecb_28]
example : tierCheck_0a42eeb04ecb_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0a42eeb04ecb_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0a42eeb04ecb_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
