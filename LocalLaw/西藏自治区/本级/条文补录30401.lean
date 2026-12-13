import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_f0133d5db50e_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f0133d5db50e_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f0133d5db50e_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f0133d5db50e_47]
example : tierCheck_f0133d5db50e_47 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f0133d5db50e_47 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f0133d5db50e_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f0133d5db50e_47 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_9996afb87eda_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9996afb87eda_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9996afb87eda_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9996afb87eda_29]
example : tierCheck_9996afb87eda_29 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9996afb87eda_29 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9996afb87eda_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9996afb87eda_29 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第五条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_23ef6a56e9fa_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_23ef6a56e9fa_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_23ef6a56e9fa_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_23ef6a56e9fa_5]
example : tierCheck_23ef6a56e9fa_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_23ef6a56e9fa_5 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_23ef6a56e9fa_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_23ef6a56e9fa_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十九条（节选）　县级以上人民政府文化市场行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_b62d991f8e76_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府文化市场行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b62d991f8e76_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b62d991f8e76_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府文化市场行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b62d991f8e76_29]
example : tierCheck_b62d991f8e76_29 true true "人民政府文化市场行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b62d991f8e76_29 true true "人民政府文化市场行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b62d991f8e76_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b62d991f8e76_29 true false "人民政府文化市场行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十八条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_ea614c42eb4b_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ea614c42eb4b_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ea614c42eb4b_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ea614c42eb4b_38]
example : tierCheck_ea614c42eb4b_38 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ea614c42eb4b_38 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ea614c42eb4b_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ea614c42eb4b_38 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a62c00e7ea04_45 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a62c00e7ea04_45 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a62c00e7ea04_45 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a62c00e7ea04_45]
example : tierCheck_a62c00e7ea04_45 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a62c00e7ea04_45 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a62c00e7ea04_45 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a62c00e7ea04_45 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
