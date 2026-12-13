import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_72bb4eca39cd_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_72bb4eca39cd_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_72bb4eca39cd_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_72bb4eca39cd_8]
example : tierCheck_72bb4eca39cd_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_72bb4eca39cd_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_72bb4eca39cd_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_72bb4eca39cd_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第七条（节选）　县级以上人民政府农村经济经营管理部门
县级以上地方机关的种类和层级
-/
def tierCheck_3b4bc875ad85_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农村经济经营管理部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3b4bc875ad85_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3b4bc875ad85_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农村经济经营管理部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3b4bc875ad85_7]
example : tierCheck_3b4bc875ad85_7 true true "人民政府农村经济经营管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3b4bc875ad85_7 true true "人民政府农村经济经营管理部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3b4bc875ad85_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3b4bc875ad85_7 true false "人民政府农村经济经营管理部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第二条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_4bcaa70420bf_2 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_4bcaa70420bf_2 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4bcaa70420bf_2 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_4bcaa70420bf_2]
example : tierCheck_4bcaa70420bf_2 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4bcaa70420bf_2 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_4bcaa70420bf_2 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4bcaa70420bf_2 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第五条（节选）　上一级人民政府渔业行政主管部门
上一级机关与直接上级的匹配
-/
def tierCheck_c58b2087891c_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业行政主管部门" ∧ directSuperior = some tier)
theorem rule_c58b2087891c_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c58b2087891c_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业行政主管部门" ∧ directSuperior = some tier := by
  simp [tierCheck_c58b2087891c_5]
example : tierCheck_c58b2087891c_5 true true "人民政府渔业行政主管部门" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_c58b2087891c_5 true true "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c58b2087891c_5 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_c58b2087891c_5 true false "人民政府渔业行政主管部门" "地级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1f21668d2bba_34 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1f21668d2bba_34 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1f21668d2bba_34 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1f21668d2bba_34]
example : tierCheck_1f21668d2bba_34 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1f21668d2bba_34 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1f21668d2bba_34 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1f21668d2bba_34 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_992dd5d68951_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_992dd5d68951_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_992dd5d68951_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_992dd5d68951_14]
example : tierCheck_992dd5d68951_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_992dd5d68951_14 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_992dd5d68951_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_992dd5d68951_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e77a4d17dba5_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e77a4d17dba5_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e77a4d17dba5_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e77a4d17dba5_7]
example : tierCheck_e77a4d17dba5_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e77a4d17dba5_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e77a4d17dba5_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e77a4d17dba5_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第八条（节选）　县级以上人民政府林业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_a1748d8fa2ae_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a1748d8fa2ae_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a1748d8fa2ae_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府林业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a1748d8fa2ae_8]
example : tierCheck_a1748d8fa2ae_8 true true "人民政府林业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a1748d8fa2ae_8 true true "人民政府林业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a1748d8fa2ae_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a1748d8fa2ae_8 true false "人民政府林业主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十五条（节选）　县级以上人民政府农业农村主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_869e5ca53212_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_869e5ca53212_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_869e5ca53212_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_869e5ca53212_25]
example : tierCheck_869e5ca53212_25 true true "人民政府农业农村主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_869e5ca53212_25 true true "人民政府农业农村主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_869e5ca53212_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_869e5ca53212_25 true false "人民政府农业农村主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三条（节选）　县级以上人民政府渔业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_ea0fab5e7bb2_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_ea0fab5e7bb2_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ea0fab5e7bb2_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_ea0fab5e7bb2_3]
example : tierCheck_ea0fab5e7bb2_3 true true "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ea0fab5e7bb2_3 true true "人民政府渔业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_ea0fab5e7bb2_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ea0fab5e7bb2_3 true false "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第五条（节选）　同级卫生行政部门
同级机关与参照层级的匹配
-/
def tierCheck_bb4dc76cee02_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生行政部门" ∧ tier = reference)
theorem rule_bb4dc76cee02_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bb4dc76cee02_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生行政部门" ∧ tier = reference := by
  simp [tierCheck_bb4dc76cee02_5]
example : tierCheck_bb4dc76cee02_5 true true "卫生行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_bb4dc76cee02_5 true true "卫生行政部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_bb4dc76cee02_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bb4dc76cee02_5 true false "卫生行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十七条（节选）　县级以上卫生行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_bb4dc76cee02_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "卫生行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_bb4dc76cee02_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bb4dc76cee02_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "卫生行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_bb4dc76cee02_17]
example : tierCheck_bb4dc76cee02_17 true true "卫生行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_bb4dc76cee02_17 true true "卫生行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_bb4dc76cee02_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bb4dc76cee02_17 true false "卫生行政部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
