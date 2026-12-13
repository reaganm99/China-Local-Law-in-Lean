import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_eed0a35e25bf_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eed0a35e25bf_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eed0a35e25bf_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eed0a35e25bf_5]
example : tierCheck_eed0a35e25bf_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eed0a35e25bf_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eed0a35e25bf_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eed0a35e25bf_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十九条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_6407868738d0_39 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_6407868738d0_39 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_6407868738d0_39 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_6407868738d0_39]
example : tierCheck_6407868738d0_39 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_6407868738d0_39 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_6407868738d0_39 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_6407868738d0_39 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_63e1be03f22c_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_63e1be03f22c_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_63e1be03f22c_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_63e1be03f22c_20]
example : tierCheck_63e1be03f22c_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_63e1be03f22c_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_63e1be03f22c_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_63e1be03f22c_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十条（节选）　同级有关部门
同级机关与参照层级的匹配
-/
def tierCheck_3eae60db6476_30 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "有关部门" ∧ tier = reference)
theorem rule_3eae60db6476_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3eae60db6476_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "有关部门" ∧ tier = reference := by
  simp [tierCheck_3eae60db6476_30]
example : tierCheck_3eae60db6476_30 true true "有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3eae60db6476_30 true true "有关部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_3eae60db6476_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3eae60db6476_30 true false "有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第五条（节选）　县级以上人民政府文物行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_65f87b0c8753_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府文物行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_65f87b0c8753_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_65f87b0c8753_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府文物行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_65f87b0c8753_5]
example : tierCheck_65f87b0c8753_5 true true "人民政府文物行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_65f87b0c8753_5 true true "人民政府文物行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_65f87b0c8753_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_65f87b0c8753_5 true false "人民政府文物行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十六条（节选）　县级以上人民政府公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_9287342dd5f6_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9287342dd5f6_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9287342dd5f6_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9287342dd5f6_26]
example : tierCheck_9287342dd5f6_26 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9287342dd5f6_26 true true "人民政府公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9287342dd5f6_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9287342dd5f6_26 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a83d2f297a4a_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a83d2f297a4a_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a83d2f297a4a_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a83d2f297a4a_31]
example : tierCheck_a83d2f297a4a_31 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a83d2f297a4a_31 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a83d2f297a4a_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a83d2f297a4a_31 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
