import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二条（节选）　本条例适用于中国（河南）自由贸易试验区（以下简称自贸试验区），包括郑州片区、开封片区和洛阳片区（以下简称各片区）以及报经国务院批准的自贸试验区扩展区域。
独立分句的直接适用与事项核对
-/
def check_47349151b751_2 : Rule :=
  ⟨none, "中国（河南）自由贸易试验区（以下简称自贸试验区），包括郑州片区、开封片区和洛阳片区（以下简称各片区）以及报经国务院批准的自贸试验区扩展区域", .direct, "本条例", false⟩
theorem rule_47349151b751_2 (e : Evidence) :
    review check_47349151b751_2 e = expected check_47349151b751_2 ↔ applies check_47349151b751_2 e :=
  conclusion_iff check_47349151b751_2 e
example : tests check_47349151b751_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二条（节选）　河南省人民代表大会常务委员会（以下简称省人大常委会）任免地方国家机关工作人员，适用本办法。
独立分句的直接适用与事项核对
-/
def check_a3d9d05d8c08_2 : Rule :=
  ⟨none, "河南省人民代表大会常务委员会（以下简称省人大常委会）任免地方国家机关工作人员", .direct, "本办法", false⟩
theorem rule_a3d9d05d8c08_2 (e : Evidence) :
    review check_a3d9d05d8c08_2 e = expected check_a3d9d05d8c08_2 ↔ applies check_a3d9d05d8c08_2 e :=
  conclusion_iff check_a3d9d05d8c08_2 e
example : tests check_a3d9d05d8c08_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二条（节选）　县级以上人民政府劳动保障行政部门对其管辖范围内的企业、民办非企业单位、个体经济组织以及与劳动者建立劳动合同关系的国家机关、事业单位、社会团体（以下统称用人单位）实施劳动保障监察，适用本条例。
独立分句的直接适用与事项核对
-/
def check_693524add130_2 : Rule :=
  ⟨none, "县级以上人民政府劳动保障行政部门对其管辖范围内的企业、民办非企业单位、个体经济组织以及与劳动者建立劳动合同关系的国家机关、事业单位、社会团体（以下统称用人单位）实施劳动保障监察", .direct, "本条例", false⟩
theorem rule_693524add130_2 (e : Evidence) :
    review check_693524add130_2 e = expected check_693524add130_2 ↔ applies check_693524add130_2 e :=
  conclusion_iff check_693524add130_2 e
example : tests check_693524add130_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二条（节选）　本省各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d76a9909748f_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作", .direct, "本条例", false⟩
theorem rule_d76a9909748f_2 (e : Evidence) :
    review check_d76a9909748f_2 e = expected check_d76a9909748f_2 ↔ applies check_d76a9909748f_2 e :=
  conclusion_iff check_d76a9909748f_2 e
example : tests check_d76a9909748f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，省人民代表大会常务委员会批准设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8f72b9c1c125_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，省人民代表大会常务委员会批准设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规", .direct, "本条例", false⟩
theorem rule_8f72b9c1c125_2 (e : Evidence) :
    review check_8f72b9c1c125_2 e = expected check_8f72b9c1c125_2 ↔ applies check_8f72b9c1c125_2 e :=
  conclusion_iff check_8f72b9c1c125_2 e
example : tests check_8f72b9c1c125_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三条（节选）　本省行政区域内根据国防需要平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_84b20201eed3_3 : Rule :=
  ⟨some "本省行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_84b20201eed3_3 (e : Evidence) :
    review check_84b20201eed3_3 e = expected check_84b20201eed3_3 ↔ applies check_84b20201eed3_3 e :=
  conclusion_iff check_84b20201eed3_3 e
example : tests check_84b20201eed3_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第六十条（节选）　农民购买种子、化肥、农药、农膜、柴油等直接用于农业生产的生产资料和技术服务，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_c45a9b0f604d_60 : Rule :=
  ⟨none, "农民购买种子、化肥、农药、农膜、柴油等直接用于农业生产的生产资料和技术服务", .byReference, "本条例执行", false⟩
theorem rule_c45a9b0f604d_60 (e : Evidence) :
    review check_c45a9b0f604d_60 e = expected check_c45a9b0f604d_60 ↔ applies check_c45a9b0f604d_60 e :=
  conclusion_iff check_c45a9b0f604d_60 e
example : tests check_c45a9b0f604d_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二条（节选）　本条例适用于本省各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
独立分句的直接适用与事项核对
-/
def check_13b32714f667_2 : Rule :=
  ⟨none, "本省各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", .direct, "本条例", false⟩
theorem rule_13b32714f667_2 (e : Evidence) :
    review check_13b32714f667_2 e = expected check_13b32714f667_2 ↔ applies check_13b32714f667_2 e :=
  conclusion_iff check_13b32714f667_2 e
example : tests check_13b32714f667_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二条（节选）　本省行政区域内见义勇为的确认以及对见义勇为人员的奖励和保障，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2ddc3bb664dd_2 : Rule :=
  ⟨some "本省行政区域内", "见义勇为的确认以及对见义勇为人员的奖励和保障", .direct, "本条例", false⟩
theorem rule_2ddc3bb664dd_2 (e : Evidence) :
    review check_2ddc3bb664dd_2 e = expected check_2ddc3bb664dd_2 ↔ applies check_2ddc3bb664dd_2 e :=
  conclusion_iff check_2ddc3bb664dd_2 e
example : tests check_2ddc3bb664dd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第二条（节选）　本省公安机关警务辅助人员的招聘、使用、保障、管理、监督等适用本条例。
独立分句的直接适用与事项核对
-/
def check_7a31d4aad759_2 : Rule :=
  ⟨none, "本省公安机关警务辅助人员的招聘、使用、保障、管理、监督等", .direct, "本条例", false⟩
theorem rule_7a31d4aad759_2 (e : Evidence) :
    review check_7a31d4aad759_2 e = expected check_7a31d4aad759_2 ↔ applies check_7a31d4aad759_2 e :=
  conclusion_iff check_7a31d4aad759_2 e
example : tests check_7a31d4aad759_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十八条（节选）　本省监狱、司法行政戒毒机关警务辅助人员的招聘、使用、管理和保障参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_7a31d4aad759_38 : Rule :=
  ⟨none, "本省监狱、司法行政戒毒机关警务辅助人员的招聘、使用、管理和保障", .byReference, "本条例执行", false⟩
theorem rule_7a31d4aad759_38 (e : Evidence) :
    review check_7a31d4aad759_38 e = expected check_7a31d4aad759_38 ↔ applies check_7a31d4aad759_38 e :=
  conclusion_iff check_7a31d4aad759_38 e
example : tests check_7a31d4aad759_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
