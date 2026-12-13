import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第四十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_29f2b5dcb97a_45 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_29f2b5dcb97a_45 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_29f2b5dcb97a_45 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_29f2b5dcb97a_45]
example : tierCheck_29f2b5dcb97a_45 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_29f2b5dcb97a_45 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_29f2b5dcb97a_45 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_29f2b5dcb97a_45 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第五条（节选）　本级人民政府农村审计主管部门
本级机关与本地层级的匹配
-/
def tierCheck_533c0384460f_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农村审计主管部门" ∧ tier = reference)
theorem rule_533c0384460f_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_533c0384460f_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农村审计主管部门" ∧ tier = reference := by
  simp [tierCheck_533c0384460f_5]
example : tierCheck_533c0384460f_5 true true "人民政府农村审计主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_533c0384460f_5 true true "人民政府农村审计主管部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_533c0384460f_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_533c0384460f_5 true false "人民政府农村审计主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第七条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_8c311be551e7_7 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_8c311be551e7_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8c311be551e7_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_8c311be551e7_7]
example : tierCheck_8c311be551e7_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8c311be551e7_7 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_8c311be551e7_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8c311be551e7_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十四条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_788e56ce49a4_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_788e56ce49a4_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_788e56ce49a4_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_788e56ce49a4_14]
example : tierCheck_788e56ce49a4_14 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_788e56ce49a4_14 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_14 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十七条（节选）　县级以上动物卫生监督机构
县级以上地方机关的种类和层级
-/
def tierCheck_788e56ce49a4_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "动物卫生监督机构" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_788e56ce49a4_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_788e56ce49a4_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "动物卫生监督机构" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_788e56ce49a4_37]
example : tierCheck_788e56ce49a4_37 true true "动物卫生监督机构" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_788e56ce49a4_37 true true "动物卫生监督机构" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_37 true false "动物卫生监督机构" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_788e56ce49a4_67 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_788e56ce49a4_67 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_788e56ce49a4_67 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_788e56ce49a4_67]
example : tierCheck_788e56ce49a4_67 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_788e56ce49a4_67 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_67 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_67 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第七十四条（节选）　县级以上人民政府畜牧兽医主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_788e56ce49a4_74 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_788e56ce49a4_74 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_788e56ce49a4_74 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府畜牧兽医主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_788e56ce49a4_74]
example : tierCheck_788e56ce49a4_74 true true "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_788e56ce49a4_74 true true "人民政府畜牧兽医主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_74 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_788e56ce49a4_74 true false "人民政府畜牧兽医主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第四十七条（节选）　县级以上人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_49e360636412_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_49e360636412_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_49e360636412_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_49e360636412_47]
example : tierCheck_49e360636412_47 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_49e360636412_47 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_47 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第四十八条（节选）　县级以上人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_49e360636412_48 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_49e360636412_48 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_49e360636412_48 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_49e360636412_48]
example : tierCheck_49e360636412_48 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_49e360636412_48 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_48 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_48 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第五十一条（节选）　县级以上人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_49e360636412_51 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_49e360636412_51 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_49e360636412_51 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_49e360636412_51]
example : tierCheck_49e360636412_51 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_49e360636412_51 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_51 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_49e360636412_51 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_016e878c4211_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_016e878c4211_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_016e878c4211_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_016e878c4211_24]
example : tierCheck_016e878c4211_24 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_016e878c4211_24 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_016e878c4211_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_016e878c4211_24 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a85a2dc4d327_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a85a2dc4d327_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a85a2dc4d327_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a85a2dc4d327_23]
example : tierCheck_a85a2dc4d327_23 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a85a2dc4d327_23 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a85a2dc4d327_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a85a2dc4d327_23 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第七条（节选）　县级以上人民政府民族事务管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_218f4dce1bfa_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府民族事务管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_218f4dce1bfa_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_218f4dce1bfa_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府民族事务管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_218f4dce1bfa_7]
example : tierCheck_218f4dce1bfa_7 true true "人民政府民族事务管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_218f4dce1bfa_7 true true "人民政府民族事务管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_218f4dce1bfa_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_218f4dce1bfa_7 true false "人民政府民族事务管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十五条（节选）　县级以上人民政府渔业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_cd30c5ab4628_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_cd30c5ab4628_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_cd30c5ab4628_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_cd30c5ab4628_15]
example : tierCheck_cd30c5ab4628_15 true true "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_cd30c5ab4628_15 true true "人民政府渔业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_cd30c5ab4628_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_cd30c5ab4628_15 true false "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第九十三条（节选）　县级以上人民政府生态环境主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_219ff7648ca9_93 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_219ff7648ca9_93 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_219ff7648ca9_93 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府生态环境主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_219ff7648ca9_93]
example : tierCheck_219ff7648ca9_93 true true "人民政府生态环境主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_219ff7648ca9_93 true true "人民政府生态环境主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_219ff7648ca9_93 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_219ff7648ca9_93 true false "人民政府生态环境主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十一条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_18f635aab24a_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_18f635aab24a_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_18f635aab24a_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_18f635aab24a_31]
example : tierCheck_18f635aab24a_31 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_18f635aab24a_31 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_31 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十七条（节选）　县级以上人民代表大会常务委员会
县级以上地方机关的种类和层级
-/
def tierCheck_18f635aab24a_37 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_18f635aab24a_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_18f635aab24a_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会常务委员会" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_18f635aab24a_37]
example : tierCheck_18f635aab24a_37 true true "人民代表大会常务委员会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_18f635aab24a_37 true true "人民代表大会常务委员会" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_37 true false "人民代表大会常务委员会" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十三条（节选）　县级以上人民政府财政部门
县级以上地方机关的种类和层级
-/
def tierCheck_18f635aab24a_63 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府财政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_18f635aab24a_63 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_18f635aab24a_63 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府财政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_18f635aab24a_63]
example : tierCheck_18f635aab24a_63 true true "人民政府财政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_18f635aab24a_63 true true "人民政府财政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_63 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_18f635aab24a_63 true false "人民政府财政部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
