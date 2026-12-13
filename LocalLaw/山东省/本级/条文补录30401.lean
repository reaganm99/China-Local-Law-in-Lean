import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十七条（节选）　本级司法行政部门
本级机关与本地层级的匹配
-/
def tierCheck_ff516fa19743_17 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "司法行政部门" ∧ tier = reference)
theorem rule_ff516fa19743_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_ff516fa19743_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "司法行政部门" ∧ tier = reference := by
  simp [tierCheck_ff516fa19743_17]
example : tierCheck_ff516fa19743_17 true true "司法行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_ff516fa19743_17 true true "司法行政部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_ff516fa19743_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_ff516fa19743_17 true false "司法行政部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十条（节选）　同级农业行政主管部门
同级机关与参照层级的匹配
-/
def tierCheck_207bebde888f_10 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "农业行政主管部门" ∧ tier = reference)
theorem rule_207bebde888f_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_207bebde888f_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "农业行政主管部门" ∧ tier = reference := by
  simp [tierCheck_207bebde888f_10]
example : tierCheck_207bebde888f_10 true true "农业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_207bebde888f_10 true true "农业行政主管部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_207bebde888f_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_207bebde888f_10 true false "农业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_25adf47f94ad_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_25adf47f94ad_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_25adf47f94ad_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_25adf47f94ad_26]
example : tierCheck_25adf47f94ad_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_25adf47f94ad_26 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十八条（节选）　县级以上人民政府卫生健康主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_25adf47f94ad_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_25adf47f94ad_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_25adf47f94ad_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府卫生健康主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_25adf47f94ad_28]
example : tierCheck_25adf47f94ad_28 true true "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_25adf47f94ad_28 true true "人民政府卫生健康主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_28 true false "人民政府卫生健康主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第六十四条（节选）　县级以上人民政府渔业行政主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_25adf47f94ad_64 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_25adf47f94ad_64 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_25adf47f94ad_64 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府渔业行政主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_25adf47f94ad_64]
example : tierCheck_25adf47f94ad_64 true true "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_25adf47f94ad_64 true true "人民政府渔业行政主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_64 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_25adf47f94ad_64 true false "人民政府渔业行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_3bab600ae07f_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_3bab600ae07f_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3bab600ae07f_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_3bab600ae07f_27]
example : tierCheck_3bab600ae07f_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3bab600ae07f_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_3bab600ae07f_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3bab600ae07f_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十条（节选）　同级劳动行政主管部门
同级机关与参照层级的匹配
-/
def tierCheck_79f283f17670_10 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "劳动行政主管部门" ∧ tier = reference)
theorem rule_79f283f17670_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_79f283f17670_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "劳动行政主管部门" ∧ tier = reference := by
  simp [tierCheck_79f283f17670_10]
example : tierCheck_79f283f17670_10 true true "劳动行政主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_79f283f17670_10 true true "劳动行政主管部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_79f283f17670_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_79f283f17670_10 true false "劳动行政主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十六条（节选）　上一级公安机关交通管理部门
上一级机关与直接上级的匹配
-/
def tierCheck_f8d99323e4e3_66 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关交通管理部门" ∧ directSuperior = some tier)
theorem rule_f8d99323e4e3_66 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f8d99323e4e3_66 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关交通管理部门" ∧ directSuperior = some tier := by
  simp [tierCheck_f8d99323e4e3_66]
example : tierCheck_f8d99323e4e3_66 true true "公安机关交通管理部门" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_f8d99323e4e3_66 true true "公安机关交通管理部门" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f8d99323e4e3_66 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_f8d99323e4e3_66 true false "公安机关交通管理部门" "地级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_4f44749c8740_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_4f44749c8740_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_4f44749c8740_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_4f44749c8740_17]
example : tierCheck_4f44749c8740_17 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_4f44749c8740_17 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_4f44749c8740_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_4f44749c8740_17 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第六条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_97c81e100efc_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_97c81e100efc_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_97c81e100efc_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_97c81e100efc_6]
example : tierCheck_97c81e100efc_6 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_97c81e100efc_6 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_97c81e100efc_6 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_97c81e100efc_6 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十六条（节选）　县级以上人民政府民政部门
县级以上地方机关的种类和层级
-/
def tierCheck_5f75e283cdf8_46 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府民政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_5f75e283cdf8_46 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_5f75e283cdf8_46 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府民政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_5f75e283cdf8_46]
example : tierCheck_5f75e283cdf8_46 true true "人民政府民政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_5f75e283cdf8_46 true true "人民政府民政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_5f75e283cdf8_46 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_5f75e283cdf8_46 true false "人民政府民政部门" "县级" "县级" (some "地级") = false := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第六十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_b3e14f148fa0_66 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b3e14f148fa0_66 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b3e14f148fa0_66 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b3e14f148fa0_66]
example : tierCheck_b3e14f148fa0_66 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b3e14f148fa0_66 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b3e14f148fa0_66 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b3e14f148fa0_66 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0384efc776c0_43 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0384efc776c0_43 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0384efc776c0_43 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0384efc776c0_43]
example : tierCheck_0384efc776c0_43 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0384efc776c0_43 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0384efc776c0_43 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0384efc776c0_43 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
