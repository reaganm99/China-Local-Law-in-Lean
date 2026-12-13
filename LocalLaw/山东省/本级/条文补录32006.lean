import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_4]
example : tierCheck_09fa367ed826_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_4 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_5]
example : tierCheck_09fa367ed826_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_15]
example : tierCheck_09fa367ed826_15 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_15 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_15 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_16]
example : tierCheck_09fa367ed826_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_38]
example : tierCheck_09fa367ed826_38 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_38 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_38 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_39 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_39 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_39 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_39]
example : tierCheck_09fa367ed826_39 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_39 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_39 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_39 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_09fa367ed826_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_09fa367ed826_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_09fa367ed826_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_09fa367ed826_40]
example : tierCheck_09fa367ed826_40 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_09fa367ed826_40 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_09fa367ed826_40 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_259f87002f4f_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_259f87002f4f_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_259f87002f4f_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_259f87002f4f_5]
example : tierCheck_259f87002f4f_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_259f87002f4f_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_259f87002f4f_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_259f87002f4f_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_4]
example : tierCheck_ff7f1656ee46_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_4 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_8]
example : tierCheck_ff7f1656ee46_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_12]
example : tierCheck_ff7f1656ee46_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_18]
example : tierCheck_ff7f1656ee46_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_31]
example : tierCheck_ff7f1656ee46_31 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_31 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_31 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ff7f1656ee46_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ff7f1656ee46_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff7f1656ee46_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ff7f1656ee46_35]
example : tierCheck_ff7f1656ee46_35 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff7f1656ee46_35 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff7f1656ee46_35 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
