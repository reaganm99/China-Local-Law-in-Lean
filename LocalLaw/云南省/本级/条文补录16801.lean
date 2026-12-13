import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二条（节选）　本条例适用于省人民代表大会常务委员会（以下简称省人大常委会）对省人民政府经济工作的监督。
独立分句的直接适用与事项核对
-/
def check_45e8c844b237_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会（以下简称省人大常委会）对省人民政府经济工作的监督", .direct, "本条例", false⟩
theorem rule_45e8c844b237_2 (e : Evidence) :
    review check_45e8c844b237_2 e = expected check_45e8c844b237_2 ↔ applies check_45e8c844b237_2 e :=
  conclusion_iff check_45e8c844b237_2 e
example : tests check_45e8c844b237_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二条（节选）　本省行政区域内公安机关警务辅助人员的招聘、使用、管理、监督和保障等适用本条例。
独立分句的直接适用与事项核对
-/
def check_78a7762085a8_2 : Rule :=
  ⟨some "本省行政区域内", "公安机关警务辅助人员的招聘、使用、管理、监督和保障等", .direct, "本条例", false⟩
theorem rule_78a7762085a8_2 (e : Evidence) :
    review check_78a7762085a8_2 e = expected check_78a7762085a8_2 ↔ applies check_78a7762085a8_2 e :=
  conclusion_iff check_78a7762085a8_2 e
example : tests check_78a7762085a8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四十四条（节选）　本省审判机关、检察机关和司法行政部门警务辅助人员的招聘、管理、监督和保障，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_78a7762085a8_44 : Rule :=
  ⟨none, "本省审判机关、检察机关和司法行政部门警务辅助人员的招聘、管理、监督和保障", .byReference, "本条例执行", false⟩
theorem rule_78a7762085a8_44 (e : Evidence) :
    review check_78a7762085a8_44 e = expected check_78a7762085a8_44 ↔ applies check_78a7762085a8_44 e :=
  conclusion_iff check_78a7762085a8_44 e
example : tests check_78a7762085a8_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二条（节选）　本省行政区域内的农村医疗卫生工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_60583ffdd8c4_2 : Rule :=
  ⟨some "本省行政区域内", "的农村医疗卫生工作", .direct, "本条例", false⟩
theorem rule_60583ffdd8c4_2 (e : Evidence) :
    review check_60583ffdd8c4_2 e = expected check_60583ffdd8c4_2 ↔ applies check_60583ffdd8c4_2 e :=
  conclusion_iff check_60583ffdd8c4_2 e
example : tests check_60583ffdd8c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二条（节选）　本实施细则适用于全省不设区的市、市辖区、县、自治县（以下简称县级）、乡、民族乡、镇（以下简称乡级）人民代表大会代表（以下简称人大代表）的选举。
独立分句的直接适用与事项核对
-/
def check_dbd3652ddcc7_2 : Rule :=
  ⟨none, "全省不设区的市、市辖区、县、自治县（以下简称县级）、乡、民族乡、镇（以下简称乡级）人民代表大会代表（以下简称人大代表）的选举", .direct, "本实施细则", false⟩
theorem rule_dbd3652ddcc7_2 (e : Evidence) :
    review check_dbd3652ddcc7_2 e = expected check_dbd3652ddcc7_2 ↔ applies check_dbd3652ddcc7_2 e :=
  conclusion_iff check_dbd3652ddcc7_2 e
example : tests check_dbd3652ddcc7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二条（节选）　本省行政区域内固体废物污染环境的防治及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_88f520676101_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_88f520676101_2 (e : Evidence) :
    review check_88f520676101_2 e = expected check_88f520676101_2 ↔ applies check_88f520676101_2 e :=
  conclusion_iff check_88f520676101_2 e
example : tests check_88f520676101_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二条（节选）　本省行政区域内无线电电磁环境的保护，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7de1530649c5_2 : Rule :=
  ⟨some "本省行政区域内", "无线电电磁环境的保护", .direct, "本条例", false⟩
theorem rule_7de1530649c5_2 (e : Evidence) :
    review check_7de1530649c5_2 e = expected check_7de1530649c5_2 ↔ applies check_7de1530649c5_2 e :=
  conclusion_iff check_7de1530649c5_2 e
example : tests check_7de1530649c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二条（节选）　在本省行政区域内从事林木种质资源保护和利用、林木品种选育、种子生产经营、管理等活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_b940776861cd_2 : Rule :=
  ⟨some "在本省行政区域内", "从事林木种质资源保护和利用、林木品种选育、种子生产经营、管理等活动", .direct, "本条例", false⟩
theorem rule_b940776861cd_2 (e : Evidence) :
    review check_b940776861cd_2 e = expected check_b940776861cd_2 ↔ applies check_b940776861cd_2 e :=
  conclusion_iff check_b940776861cd_2 e
example : tests check_b940776861cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内，面向社会举办学校及其他教育机构（以下统称民办学校）的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3235798723b2_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内，面向社会举办学校及其他教育机构（以下统称民办学校）的活动", .direct, "本条例", false⟩
theorem rule_3235798723b2_2 (e : Evidence) :
    review check_3235798723b2_2 e = expected check_3235798723b2_2 ↔ applies check_3235798723b2_2 e :=
  conclusion_iff check_3235798723b2_2 e
example : tests check_3235798723b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二条（节选）　本省民族团结进步示范区（以下简称示范区）的规划与建设、保障与服务等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2591f34581ed_2 : Rule :=
  ⟨none, "本省民族团结进步示范区（以下简称示范区）的规划与建设、保障与服务等活动", .direct, "本条例", false⟩
theorem rule_2591f34581ed_2 (e : Evidence) :
    review check_2591f34581ed_2 e = expected check_2591f34581ed_2 ↔ applies check_2591f34581ed_2 e :=
  conclusion_iff check_2591f34581ed_2 e
example : tests check_2591f34581ed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二条（节选）　澄江化石地世界自然遗产（以下简称澄江化石地）的保护、利用及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f3783eef4937_2 : Rule :=
  ⟨none, "澄江化石地世界自然遗产（以下简称澄江化石地）的保护、利用及其监督管理", .direct, "本条例", false⟩
theorem rule_f3783eef4937_2 (e : Evidence) :
    review check_f3783eef4937_2 e = expected check_f3783eef4937_2 ↔ applies check_f3783eef4937_2 e :=
  conclusion_iff check_f3783eef4937_2 e
example : tests check_f3783eef4937_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二条（节选）　本省行政区域内燃气的规划建设、经营使用、设施保护、安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_945afbc0a546_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划建设、经营使用、设施保护、安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_945afbc0a546_2 (e : Evidence) :
    review check_945afbc0a546_2 e = expected check_945afbc0a546_2 ↔ applies check_945afbc0a546_2 e :=
  conclusion_iff check_945afbc0a546_2 e
example : tests check_945afbc0a546_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二条（节选）　本条例适用于本省行政区域内生物多样性的保护、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_79a220f59bf1_2 : Rule :=
  ⟨some "本省行政区域内", "生物多样性的保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_79a220f59bf1_2 (e : Evidence) :
    review check_79a220f59bf1_2 e = expected check_79a220f59bf1_2 ↔ applies check_79a220f59bf1_2 e :=
  conclusion_iff check_79a220f59bf1_2 e
example : tests check_79a220f59bf1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二条（节选）　本条例适用于本省行政区域内的企业、事业单位、有雇工的个体工商户、民办非企业单位、国家机关和社会团体（以下统称用人单位）的职工劳动权益保障。
独立分句的直接适用与事项核对
-/
def check_64f566872831_2 : Rule :=
  ⟨some "本省行政区域内", "的企业、事业单位、有雇工的个体工商户、民办非企业单位、国家机关和社会团体（以下统称用人单位）的职工劳动权益保障", .direct, "本条例", false⟩
theorem rule_64f566872831_2 (e : Evidence) :
    review check_64f566872831_2 e = expected check_64f566872831_2 ↔ applies check_64f566872831_2 e :=
  conclusion_iff check_64f566872831_2 e
example : tests check_64f566872831_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二条（节选）　本省行政区域内从事陆生野生动物保护及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_70c04c95a4c5_2 : Rule :=
  ⟨some "本省行政区域内", "从事陆生野生动物保护及相关活动", .direct, "本条例", false⟩
theorem rule_70c04c95a4c5_2 (e : Evidence) :
    review check_70c04c95a4c5_2 e = expected check_70c04c95a4c5_2 ↔ applies check_70c04c95a4c5_2 e :=
  conclusion_iff check_70c04c95a4c5_2 e
example : tests check_70c04c95a4c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二条（节选）　本省各级人民代表大会、县级以上人民代表大会常务委员会（以下简称人大常委会）审查和批准预算、预算调整方案、决算，监督预算执行，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e7cdf2e70fbc_2 : Rule :=
  ⟨none, "本省各级人民代表大会、县级以上人民代表大会常务委员会（以下简称人大常委会）审查和批准预算、预算调整方案、决算，监督预算执行", .direct, "本条例", false⟩
theorem rule_e7cdf2e70fbc_2 (e : Evidence) :
    review check_e7cdf2e70fbc_2 e = expected check_e7cdf2e70fbc_2 ↔ applies check_e7cdf2e70fbc_2 e :=
  conclusion_iff check_e7cdf2e70fbc_2 e
example : tests check_e7cdf2e70fbc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
