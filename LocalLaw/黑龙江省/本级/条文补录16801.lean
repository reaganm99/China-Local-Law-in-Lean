import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，省人民代表大会常务委员会（以下简称常务委员会）批准设区的市的地方性法规、自治县的自治条例和单行条例，适用本条例。
独立分句的直接适用与事项核对
-/
def check_56ec4f7d4708_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，省人民代表大会常务委员会（以下简称常务委员会）批准设区的市的地方性法规、自治县的自治条例和单行条例", .direct, "本条例", false⟩
theorem rule_56ec4f7d4708_2 (e : Evidence) :
    review check_56ec4f7d4708_2 e = expected check_56ec4f7d4708_2 ↔ applies check_56ec4f7d4708_2 e :=
  conclusion_iff check_56ec4f7d4708_2 e
example : tests check_56ec4f7d4708_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二条（节选）　本省行政区域内的劳动者求职与就业，用人单位招用人员和各类职业中介机构从事职业介绍活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_84da2867285b_2 : Rule :=
  ⟨some "本省行政区域内", "的劳动者求职与就业，用人单位招用人员和各类职业中介机构从事职业介绍活动", .direct, "本条例", false⟩
theorem rule_84da2867285b_2 (e : Evidence) :
    review check_84da2867285b_2 e = expected check_84da2867285b_2 ↔ applies check_84da2867285b_2 e :=
  conclusion_iff check_84da2867285b_2 e
example : tests check_84da2867285b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二条（节选）　本省行政区域内固体废物污染的防治适用本条例。
独立分句的直接适用与事项核对
-/
def check_9e85cf7fb87a_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染的防治", .direct, "本条例", false⟩
theorem rule_9e85cf7fb87a_2 (e : Evidence) :
    review check_9e85cf7fb87a_2 e = expected check_9e85cf7fb87a_2 ↔ applies check_9e85cf7fb87a_2 e :=
  conclusion_iff check_9e85cf7fb87a_2 e
example : tests check_9e85cf7fb87a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第四十一条（节选）　抢险救灾工程、临时性建筑和农民自建两层以下住宅的勘察、设计不适用本条例。
独立分句的排除适用与事项核对
-/
def check_c2c080fa5a85_41 : Rule :=
  ⟨none, "抢险救灾工程、临时性建筑和农民自建两层以下住宅的勘察、设计", .exclude, "本条例", false⟩
theorem rule_c2c080fa5a85_41 (e : Evidence) :
    review check_c2c080fa5a85_41 e = expected check_c2c080fa5a85_41 ↔ applies check_c2c080fa5a85_41 e :=
  conclusion_iff check_c2c080fa5a85_41 e
example : tests check_c2c080fa5a85_41 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内面向社会举办学校以及其他教育机构（以下统称民办学校）的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_22f965fc617c_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内面向社会举办学校以及其他教育机构（以下统称民办学校）的活动", .direct, "本条例", false⟩
theorem rule_22f965fc617c_2 (e : Evidence) :
    review check_22f965fc617c_2 e = expected check_22f965fc617c_2 ↔ applies check_22f965fc617c_2 e :=
  conclusion_iff check_22f965fc617c_2 e
example : tests check_22f965fc617c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二条（节选）　本条例适用于本省行政区域内的涉案物价格鉴证活动。
独立分句的直接适用与事项核对
-/
def check_70c73e77f330_2 : Rule :=
  ⟨some "本省行政区域内", "的涉案物价格鉴证活动", .direct, "本条例", false⟩
theorem rule_70c73e77f330_2 (e : Evidence) :
    review check_70c73e77f330_2 e = expected check_70c73e77f330_2 ↔ applies check_70c73e77f330_2 e :=
  conclusion_iff check_70c73e77f330_2 e
example : tests check_70c73e77f330_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二条（节选）　在本省行政区域内从事野生动物保护以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1ee7c0d77968_2 : Rule :=
  ⟨some "在本省行政区域内", "从事野生动物保护以及相关活动", .direct, "本条例", false⟩
theorem rule_1ee7c0d77968_2 (e : Evidence) :
    review check_1ee7c0d77968_2 e = expected check_1ee7c0d77968_2 ↔ applies check_1ee7c0d77968_2 e :=
  conclusion_iff check_1ee7c0d77968_2 e
example : tests check_1ee7c0d77968_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
