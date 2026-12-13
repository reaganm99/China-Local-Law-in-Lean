import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第五条（节选）　县级以上地方人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_dfb792b14ae0_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_dfb792b14ae0_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_dfb792b14ae0_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_dfb792b14ae0_5]
example : tierCheck_dfb792b14ae0_5 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_dfb792b14ae0_5 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_dfb792b14ae0_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_dfb792b14ae0_5 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第十条（节选）　县级以上地方人民政府教育行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_d8eb20f487d2_10 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府教育行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d8eb20f487d2_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d8eb20f487d2_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府教育行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d8eb20f487d2_10]
example : tierCheck_d8eb20f487d2_10 true true "人民政府教育行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d8eb20f487d2_10 true true "人民政府教育行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d8eb20f487d2_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d8eb20f487d2_10 true false "人民政府教育行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十二条（节选）　县级以上地方各级人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_2393661c19f3_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2393661c19f3_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2393661c19f3_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2393661c19f3_32]
example : tierCheck_2393661c19f3_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2393661c19f3_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2393661c19f3_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2393661c19f3_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第三十三条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_53d5586fa099_33 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_53d5586fa099_33 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_53d5586fa099_33 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_53d5586fa099_33]
example : tierCheck_53d5586fa099_33 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_53d5586fa099_33 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_53d5586fa099_33 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_53d5586fa099_33 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
