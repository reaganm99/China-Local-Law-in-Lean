import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第三条（节选）　本条例所称地名，是指具有指位功能的自然地理实体和人文地理实体名称，包括：（一）山、河、湖等名称；（二）行政区划及社区、建制村（嘎查）名称；
列举前两项归类核对
-/
def check_be39493878b4_3 : Rule :=
  ⟨"本条例所称地名，是指具有指位功能的自然地理实体和人文地理实体名称，包括", .member, "山、河、湖等名称", "行政区划及社区、建制村（嘎查）名称"⟩
theorem rule_be39493878b4_3 (e : Evidence) (i : Position) :
    review check_be39493878b4_3 e i = .listed ↔
    e.applies check_be39493878b4_3 i (words check_be39493878b4_3 i) = .yes ∧
    e.fact check_be39493878b4_3 i (words check_be39493878b4_3 i) = .yes :=
  positive_iff check_be39493878b4_3 e i
example : tests check_be39493878b4_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十二条（节选）　《房地产开发项目建设条件意见书》包括以下内容：（一）项目性质、规模和开发期限；（二）规划设计要求及土地使用权取得方式；
列举前两项归类核对
-/
def check_8b7e46a3ca14_12 : Rule :=
  ⟨"《房地产开发项目建设条件意见书》包括以下内容", .member, "项目性质、规模和开发期限", "规划设计要求及土地使用权取得方式"⟩
theorem rule_8b7e46a3ca14_12 (e : Evidence) (i : Position) :
    review check_8b7e46a3ca14_12 e i = .listed ↔
    e.applies check_8b7e46a3ca14_12 i (words check_8b7e46a3ca14_12 i) = .yes ∧
    e.fact check_8b7e46a3ca14_12 i (words check_8b7e46a3ca14_12 i) = .yes :=
  positive_iff check_8b7e46a3ca14_12 e i
example : tests check_8b7e46a3ca14_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十六条（节选）　综合验收包括下列内容：（一）规划设计要求的落实情况；（二）基础设施和公共服务设施的配套建设情况；
列举前两项归类核对
-/
def check_8b7e46a3ca14_16 : Rule :=
  ⟨"综合验收包括下列内容", .member, "规划设计要求的落实情况", "基础设施和公共服务设施的配套建设情况"⟩
theorem rule_8b7e46a3ca14_16 (e : Evidence) (i : Position) :
    review check_8b7e46a3ca14_16 e i = .listed ↔
    e.applies check_8b7e46a3ca14_16 i (words check_8b7e46a3ca14_16 i) = .yes ∧
    e.fact check_8b7e46a3ca14_16 i (words check_8b7e46a3ca14_16 i) = .yes :=
  positive_iff check_8b7e46a3ca14_16 e i
example : tests check_8b7e46a3ca14_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第六条（节选）　包括：（一）依法登记、专门从事志愿服务活动的非营利性社会团体；（二）国家机关、企业事业单位以及其他依法设立的组织成立的从事志愿服务的团体。
列举前两项归类核对
-/
def check_194f17f0e88d_6 : Rule :=
  ⟨"包括", .member, "依法登记、专门从事志愿服务活动的非营利性社会团体", "国家机关、企业事业单位以及其他依法设立的组织成立的从事志愿服务的团体"⟩
theorem rule_194f17f0e88d_6 (e : Evidence) (i : Position) :
    review check_194f17f0e88d_6 e i = .listed ↔
    e.applies check_194f17f0e88d_6 i (words check_194f17f0e88d_6 i) = .yes ∧
    e.fact check_194f17f0e88d_6 i (words check_194f17f0e88d_6 i) = .yes :=
  positive_iff check_194f17f0e88d_6 e i
example : tests check_194f17f0e88d_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十六条（节选）　《水土保持方案报告书》包括以下内容：（一）建设项目概况；（二）水土流失预测；
列举前两项归类核对
-/
def check_c36a0377ffda_16 : Rule :=
  ⟨"《水土保持方案报告书》包括以下内容", .member, "建设项目概况", "水土流失预测"⟩
theorem rule_c36a0377ffda_16 (e : Evidence) (i : Position) :
    review check_c36a0377ffda_16 e i = .listed ↔
    e.applies check_c36a0377ffda_16 i (words check_c36a0377ffda_16 i) = .yes ∧
    e.fact check_c36a0377ffda_16 i (words check_c36a0377ffda_16 i) = .yes :=
  positive_iff check_c36a0377ffda_16 e i
example : tests check_c36a0377ffda_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二十八条（节选）　市和旗县区人民政府水行政主管部门应当定期向社会公告水土保持监测情况，公告包括以下事项：（一）水土流失类型、面积、强度、分布状况和变化趋势；（二）水土流失造成的危害；
列举前两项归类核对
-/
def check_c36a0377ffda_28 : Rule :=
  ⟨"市和旗县区人民政府水行政主管部门应当定期向社会公告水土保持监测情况，公告包括以下事项", .member, "水土流失类型、面积、强度、分布状况和变化趋势", "水土流失造成的危害"⟩
theorem rule_c36a0377ffda_28 (e : Evidence) (i : Position) :
    review check_c36a0377ffda_28 e i = .listed ↔
    e.applies check_c36a0377ffda_28 i (words check_c36a0377ffda_28 i) = .yes ∧
    e.fact check_c36a0377ffda_28 i (words check_c36a0377ffda_28 i) = .yes :=
  positive_iff check_c36a0377ffda_28 e i
example : tests check_c36a0377ffda_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
