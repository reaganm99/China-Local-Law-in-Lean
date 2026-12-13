import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第三条（节选）　本条例所称城建档案是指在城市规划、建设及其管理活动中直接形成的对国家和社会以及城市发展具有保存价值的文字、图纸、图表、声像和其他载体形式的文件材料。
定义的属类与限定语核对
-/
def check_a064dd8dea17_3 : Rule :=
  ⟨"城建档案", "在城市规划、建设及其管理活动中直接形成的对国家和社会以及城市发展具有保存价值的文字、图纸、图表、声像和其他载体形式", "文件材料", []⟩
theorem rule_a064dd8dea17_3 (e : Evidence) :
    review check_a064dd8dea17_3 e = .matched ↔ fits check_a064dd8dea17_3 e :=
  matched_iff check_a064dd8dea17_3 e
example : tests check_a064dd8dea17_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二条（节选）　本条例所称房地产开发经营，是指房地产开发企业在本市行政区域内城市规划区国有土地上进行基础设施建设、房屋建设，并转让房地产开发项目或者销售、出租商品房的行为。
定义的属类与限定语核对
-/
def check_9fb75a0608cc_2 : Rule :=
  ⟨"房地产开发经营", "房地产开发企业在本市行政区域内城市规划区国有土地上进行基础设施建设、房屋建设，并转让房地产开发项目或者销售、出租商品房", "行为", []⟩
theorem rule_9fb75a0608cc_2 (e : Evidence) :
    review check_9fb75a0608cc_2 e = .matched ↔ fits check_9fb75a0608cc_2 e :=
  matched_iff check_9fb75a0608cc_2 e
example : tests check_9fb75a0608cc_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
