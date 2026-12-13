import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二条（节选）　在本市行政区域内从事产品生产、销售及相关活动和对产品质量实施监督，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0dd2d8b7571c_2 : Rule :=
  ⟨some "在本市行政区域内", "从事产品生产、销售及相关活动和对产品质量实施监督", .direct, "本条例", false⟩
theorem rule_0dd2d8b7571c_2 (e : Evidence) :
    review check_0dd2d8b7571c_2 e = expected check_0dd2d8b7571c_2 ↔ applies check_0dd2d8b7571c_2 e :=
  conclusion_iff check_0dd2d8b7571c_2 e
example : tests check_0dd2d8b7571c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第二条（节选）　对企业、个体经济组织、民办非企业单位以及与劳动者建立或者形成劳动关系的其他组织（以下简称用人单位）实施劳动保障监察，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4a656ddb1a62_2 : Rule :=
  ⟨none, "对企业、个体经济组织、民办非企业单位以及与劳动者建立或者形成劳动关系的其他组织（以下简称用人单位）实施劳动保障监察", .direct, "本条例", false⟩
theorem rule_4a656ddb1a62_2 (e : Evidence) :
    review check_4a656ddb1a62_2 e = expected check_4a656ddb1a62_2 ↔ applies check_4a656ddb1a62_2 e :=
  conclusion_iff check_4a656ddb1a62_2 e
example : tests check_4a656ddb1a62_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二条（节选）　本市行政区域内医疗机构的设置审批、执业许可、执业活动及其监督管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_7f757487f8e1_2 : Rule :=
  ⟨some "本市行政区域内", "医疗机构的设置审批、执业许可、执业活动及其监督管理", .direct, "本条例", false⟩
theorem rule_7f757487f8e1_2 (e : Evidence) :
    review check_7f757487f8e1_2 e = expected check_7f757487f8e1_2 ↔ applies check_7f757487f8e1_2 e :=
  conclusion_iff check_7f757487f8e1_2 e
example : tests check_7f757487f8e1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二条（节选）　本市各级人大常委会决定任免、任免、批准任免国家机关工作人员，接受国家机关工作人员辞职，撤销国家机关工作人员职务，以及对国家机关工作人员进行监督等工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d247b3f1c772_2 : Rule :=
  ⟨none, "本市各级人大常委会决定任免、任免、批准任免国家机关工作人员，接受国家机关工作人员辞职，撤销国家机关工作人员职务，以及对国家机关工作人员进行监督等工作", .direct, "本条例", false⟩
theorem rule_d247b3f1c772_2 (e : Evidence) :
    review check_d247b3f1c772_2 e = expected check_d247b3f1c772_2 ↔ applies check_d247b3f1c772_2 e :=
  conclusion_iff check_d247b3f1c772_2 e
example : tests check_d247b3f1c772_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二条（节选）　因公共利益需要，在本市行政区域内国有土地上实施房屋征收与补偿（以下简称房屋征收与补偿），适用本条例。
独立分句的直接适用与事项核对
-/
def check_5ece454ddfa6_2 : Rule :=
  ⟨none, "因公共利益需要，在本市行政区域内国有土地上实施房屋征收与补偿（以下简称房屋征收与补偿）", .direct, "本条例", false⟩
theorem rule_5ece454ddfa6_2 (e : Evidence) :
    review check_5ece454ddfa6_2 e = expected check_5ece454ddfa6_2 ↔ applies check_5ece454ddfa6_2 e :=
  conclusion_iff check_5ece454ddfa6_2 e
example : tests check_5ece454ddfa6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二条（节选）　制定、修改、废止和解释本市地方性法规（以下简称法规），批准自治条例、单行条例，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_6e1533977beb_2 : Rule :=
  ⟨none, "制定、修改、废止和解释本市地方性法规（以下简称法规），批准自治条例、单行条例，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_6e1533977beb_2 (e : Evidence) :
    review check_6e1533977beb_2 e = expected check_6e1533977beb_2 ↔ applies check_6e1533977beb_2 e :=
  conclusion_iff check_6e1533977beb_2 e
example : tests check_6e1533977beb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第五十一条（节选）　本市建筑物、构筑物用地范围内非市政公用管线管理，参照本条例有关规定执行。
独立分句的参照执行与事项核对
-/
def check_7b5d1b11c9b6_51 : Rule :=
  ⟨none, "本市建筑物、构筑物用地范围内非市政公用管线管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_7b5d1b11c9b6_51 (e : Evidence) :
    review check_7b5d1b11c9b6_51 e = expected check_7b5d1b11c9b6_51 ↔ applies check_7b5d1b11c9b6_51 e :=
  conclusion_iff check_7b5d1b11c9b6_51 e
example : tests check_7b5d1b11c9b6_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二条（节选）　本市行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_27101f8a98b3_2 : Rule :=
  ⟨some "本市行政区域内", "特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理", .direct, "本条例", false⟩
theorem rule_27101f8a98b3_2 (e : Evidence) :
    review check_27101f8a98b3_2 e = expected check_27101f8a98b3_2 ↔ applies check_27101f8a98b3_2 e :=
  conclusion_iff check_27101f8a98b3_2 e
example : tests check_27101f8a98b3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第二条（节选）　本市行政区域内的企业事业单位、个体经济组织、民办非企业单位、国家机关和社会团体等用人单位的职工权益保障，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a8a6f7291199_2 : Rule :=
  ⟨some "本市行政区域内", "的企业事业单位、个体经济组织、民办非企业单位、国家机关和社会团体等用人单位的职工权益保障", .direct, "本条例", false⟩
theorem rule_a8a6f7291199_2 (e : Evidence) :
    review check_a8a6f7291199_2 e = expected check_a8a6f7291199_2 ↔ applies check_a8a6f7291199_2 e :=
  conclusion_iff check_a8a6f7291199_2 e
example : tests check_a8a6f7291199_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二条（节选）　本条例适用于本市行政区域内航道的规划、建设、养护、保护以及相关监督管理等活动；
独立分句的直接适用与事项核对
-/
def check_01b1d183b832_2 : Rule :=
  ⟨some "本市行政区域内", "航道的规划、建设、养护、保护以及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_01b1d183b832_2 (e : Evidence) :
    review check_01b1d183b832_2 e = expected check_01b1d183b832_2 ↔ applies check_01b1d183b832_2 e :=
  conclusion_iff check_01b1d183b832_2 e
example : tests check_01b1d183b832_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二条（节选）　本市通航水域船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、燃料供受、装卸、打捞等与水域环境有关的作业活动（以下统称有关作业活动），适用本条例。
独立分句的直接适用与事项核对
-/
def check_f2ca92bce3e8_2 : Rule :=
  ⟨none, "本市通航水域船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、燃料供受、装卸、打捞等与水域环境有关的作业活动（以下统称有关作业活动）", .direct, "本条例", false⟩
theorem rule_f2ca92bce3e8_2 (e : Evidence) :
    review check_f2ca92bce3e8_2 e = expected check_f2ca92bce3e8_2 ↔ applies check_f2ca92bce3e8_2 e :=
  conclusion_iff check_f2ca92bce3e8_2 e
example : tests check_f2ca92bce3e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三条（节选）　本市行政性收费和事业性收费（以下简称行政事业性收费）的设定、实施、管理和监督，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c7cd60342733_3 : Rule :=
  ⟨none, "本市行政性收费和事业性收费（以下简称行政事业性收费）的设定、实施、管理和监督", .direct, "本条例", false⟩
theorem rule_c7cd60342733_3 (e : Evidence) :
    review check_c7cd60342733_3 e = expected check_c7cd60342733_3 ↔ applies check_c7cd60342733_3 e :=
  conclusion_iff check_c7cd60342733_3 e
example : tests check_c7cd60342733_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二条（节选）　本市行政区域内的遗体和人体器官捐献及其有关活动，适用本条例；
独立分句的直接适用与事项核对
-/
def check_68808a260b78_2 : Rule :=
  ⟨some "本市行政区域内", "的遗体和人体器官捐献及其有关活动", .direct, "本条例", false⟩
theorem rule_68808a260b78_2 (e : Evidence) :
    review check_68808a260b78_2 e = expected check_68808a260b78_2 ↔ applies check_68808a260b78_2 e :=
  conclusion_iff check_68808a260b78_2 e
example : tests check_68808a260b78_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二条（节选）　市、区县（自治县）人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算的执行，适用本条例。
独立分句的直接适用与事项核对
-/
def check_cba3fcc5f6a4_2 : Rule :=
  ⟨none, "市、区县（自治县）人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算的执行", .direct, "本条例", false⟩
theorem rule_cba3fcc5f6a4_2 (e : Evidence) :
    review check_cba3fcc5f6a4_2 e = expected check_cba3fcc5f6a4_2 ↔ applies check_cba3fcc5f6a4_2 e :=
  conclusion_iff check_cba3fcc5f6a4_2 e
example : tests check_cba3fcc5f6a4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
