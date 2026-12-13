import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十七条（节选）　上一级人民政府主管部门
上一级机关与直接上级的匹配
-/
def tierCheck_a23e6517915b_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府主管部门" ∧ directSuperior = some tier)
theorem rule_a23e6517915b_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a23e6517915b_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府主管部门" ∧ directSuperior = some tier := by
  simp [tierCheck_a23e6517915b_27]
example : tierCheck_a23e6517915b_27 true true "人民政府主管部门" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_a23e6517915b_27 true true "人民政府主管部门" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a23e6517915b_27 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_a23e6517915b_27 true false "人民政府主管部门" "地级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_953d6b5ac9f7_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_953d6b5ac9f7_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_953d6b5ac9f7_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_953d6b5ac9f7_5]
example : tierCheck_953d6b5ac9f7_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_953d6b5ac9f7_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_953d6b5ac9f7_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_953d6b5ac9f7_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_29affa43c86a_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_29affa43c86a_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_29affa43c86a_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_29affa43c86a_32]
example : tierCheck_29affa43c86a_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_29affa43c86a_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_29affa43c86a_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_29affa43c86a_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十四条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_0dada6e1046a_14 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_0dada6e1046a_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0dada6e1046a_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_0dada6e1046a_14]
example : tierCheck_0dada6e1046a_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0dada6e1046a_14 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_0dada6e1046a_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0dada6e1046a_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十八条（节选）　县级以上人民政府交通运输主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_58d2dc9e7847_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_58d2dc9e7847_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_58d2dc9e7847_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府交通运输主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_58d2dc9e7847_18]
example : tierCheck_58d2dc9e7847_18 true true "人民政府交通运输主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_58d2dc9e7847_18 true true "人民政府交通运输主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_58d2dc9e7847_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_58d2dc9e7847_18 true false "人民政府交通运输主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_9e7caa90ef8e_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9e7caa90ef8e_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9e7caa90ef8e_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9e7caa90ef8e_12]
example : tierCheck_9e7caa90ef8e_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9e7caa90ef8e_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9e7caa90ef8e_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9e7caa90ef8e_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fd3023166bb4_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fd3023166bb4_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fd3023166bb4_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fd3023166bb4_16]
example : tierCheck_fd3023166bb4_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fd3023166bb4_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fd3023166bb4_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fd3023166bb4_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十四条（节选）　县级以上人大常委会
县级以上地方机关的种类和层级
-/
def tierCheck_2c926628545b_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人大常委会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2c926628545b_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2c926628545b_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人大常委会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2c926628545b_24]
example : tierCheck_2c926628545b_24 true true "人大常委会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2c926628545b_24 true true "人大常委会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2c926628545b_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2c926628545b_24 true false "人大常委会" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_34c58cabc6c3_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_34c58cabc6c3_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_34c58cabc6c3_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_34c58cabc6c3_13]
example : tierCheck_34c58cabc6c3_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_34c58cabc6c3_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_34c58cabc6c3_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_34c58cabc6c3_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三条（节选）　县级以上人民代表大会
县级以上地方机关的种类和层级
-/
def tierCheck_7f6c61f49d03_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7f6c61f49d03_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7f6c61f49d03_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7f6c61f49d03_3]
example : tierCheck_7f6c61f49d03_3 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7f6c61f49d03_3 true true "人民代表大会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7f6c61f49d03_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7f6c61f49d03_3 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第四条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_7f6c61f49d03_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_7f6c61f49d03_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_7f6c61f49d03_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_7f6c61f49d03_4]
example : tierCheck_7f6c61f49d03_4 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_7f6c61f49d03_4 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_7f6c61f49d03_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_7f6c61f49d03_4 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
