import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第六十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_b953d58365b5_60 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b953d58365b5_60 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b953d58365b5_60 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b953d58365b5_60]
example : tierCheck_b953d58365b5_60 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b953d58365b5_60 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b953d58365b5_60 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b953d58365b5_60 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十二条（节选）　县级以上人民政府农业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_9daca2d18a89_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9daca2d18a89_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9daca2d18a89_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9daca2d18a89_12]
example : tierCheck_9daca2d18a89_12 true true "人民政府农业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9daca2d18a89_12 true true "人民政府农业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9daca2d18a89_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9daca2d18a89_12 true false "人民政府农业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e318118f0e45_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e318118f0e45_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e318118f0e45_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e318118f0e45_14]
example : tierCheck_e318118f0e45_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e318118f0e45_14 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e318118f0e45_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e318118f0e45_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_edbfb52739d6_2 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_edbfb52739d6_2 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_edbfb52739d6_2 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_edbfb52739d6_2]
example : tierCheck_edbfb52739d6_2 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_edbfb52739d6_2 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_edbfb52739d6_2 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_edbfb52739d6_2 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_ef334dbfde52_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ef334dbfde52_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ef334dbfde52_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ef334dbfde52_5]
example : tierCheck_ef334dbfde52_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ef334dbfde52_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ef334dbfde52_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ef334dbfde52_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十四条（节选）　县级以上人民政府野生动物主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ef334dbfde52_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府野生动物主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ef334dbfde52_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ef334dbfde52_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府野生动物主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ef334dbfde52_14]
example : tierCheck_ef334dbfde52_14 true true "人民政府野生动物主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ef334dbfde52_14 true true "人民政府野生动物主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ef334dbfde52_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ef334dbfde52_14 true false "人民政府野生动物主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第六条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_406dceff1c4c_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_406dceff1c4c_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_406dceff1c4c_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_406dceff1c4c_6]
example : tierCheck_406dceff1c4c_6 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_406dceff1c4c_6 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_406dceff1c4c_6 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_406dceff1c4c_6 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第六条（节选）　县级以上各级人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_996a48c15d98_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_996a48c15d98_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_996a48c15d98_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_996a48c15d98_6]
example : tierCheck_996a48c15d98_6 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_996a48c15d98_6 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_996a48c15d98_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_996a48c15d98_6 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第十一条（节选）　县级以上人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_bbfd0346473f_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_bbfd0346473f_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bbfd0346473f_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_bbfd0346473f_11]
example : tierCheck_bbfd0346473f_11 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_bbfd0346473f_11 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_bbfd0346473f_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bbfd0346473f_11 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_57b3eac4a48f_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_57b3eac4a48f_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_57b3eac4a48f_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_57b3eac4a48f_23]
example : tierCheck_57b3eac4a48f_23 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_57b3eac4a48f_23 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_57b3eac4a48f_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_57b3eac4a48f_23 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第五十四条（节选）　县级以上人民政府渔业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1aa3b7c3a431_54 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1aa3b7c3a431_54 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1aa3b7c3a431_54 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1aa3b7c3a431_54]
example : tierCheck_1aa3b7c3a431_54 true true "人民政府渔业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1aa3b7c3a431_54 true true "人民政府渔业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1aa3b7c3a431_54 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1aa3b7c3a431_54 true false "人民政府渔业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第四十一条（节选）　县级以上人民政府卫生健康主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_4cf6228e3d8f_41 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4cf6228e3d8f_41 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4cf6228e3d8f_41 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4cf6228e3d8f_41]
example : tierCheck_4cf6228e3d8f_41 true true "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4cf6228e3d8f_41 true true "人民政府卫生健康主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4cf6228e3d8f_41 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4cf6228e3d8f_41 true false "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第十一条（节选）　县级以上生态环境主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ec50cc93b5b7_11 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ec50cc93b5b7_11 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ec50cc93b5b7_11 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ec50cc93b5b7_11]
example : tierCheck_ec50cc93b5b7_11 true true "生态环境主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ec50cc93b5b7_11 true true "生态环境主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ec50cc93b5b7_11 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ec50cc93b5b7_11 true false "生态环境主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
