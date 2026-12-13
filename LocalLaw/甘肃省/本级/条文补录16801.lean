import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第四十条（节选）　审判机关、检察机关和司法行政机关警务辅助人员的招聘、保障、监督和管理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_0038ef84349d_40 : Rule :=
  ⟨none, "审判机关、检察机关和司法行政机关警务辅助人员的招聘、保障、监督和管理", .byReference, "本条例执行", false⟩
theorem rule_0038ef84349d_40 (e : Evidence) :
    review check_0038ef84349d_40 e = expected check_0038ef84349d_40 ↔ applies check_0038ef84349d_40 e :=
  conclusion_iff check_0038ef84349d_40 e
example : tests check_0038ef84349d_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第二条（节选）　本省县级以上各级人民代表大会常务委员会（以下简称人大常委会）对本级预算执行和其他财政收支审计工作报告所反映问题整改情况的监督适用本办法。
独立分句的直接适用与事项核对
-/
def check_703e67c27460_2 : Rule :=
  ⟨none, "本省县级以上各级人民代表大会常务委员会（以下简称人大常委会）对本级预算执行和其他财政收支审计工作报告所反映问题整改情况的监督", .direct, "本办法", false⟩
theorem rule_703e67c27460_2 (e : Evidence) :
    review check_703e67c27460_2 e = expected check_703e67c27460_2 ↔ applies check_703e67c27460_2 e :=
  conclusion_iff check_703e67c27460_2 e
example : tests check_703e67c27460_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市、自治州、嘉峪关市的地方性法规和民族自治地方的自治条例、单行条例，适用本条例。
独立分句的直接适用与事项核对
-/
def check_32091514bb1a_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市、自治州、嘉峪关市的地方性法规和民族自治地方的自治条例、单行条例", .direct, "本条例", false⟩
theorem rule_32091514bb1a_2 (e : Evidence) :
    review check_32091514bb1a_2 e = expected check_32091514bb1a_2 ↔ applies check_32091514bb1a_2 e :=
  conclusion_iff check_32091514bb1a_2 e
example : tests check_32091514bb1a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第二条（节选）　在本省行政区域内从事野生动物保护及相关活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_32cd9c7b7453_2 : Rule :=
  ⟨some "在本省行政区域内", "从事野生动物保护及相关活动", .direct, "本办法", false⟩
theorem rule_32cd9c7b7453_2 (e : Evidence) :
    review check_32cd9c7b7453_2 e = expected check_32cd9c7b7453_2 ↔ applies check_32cd9c7b7453_2 e :=
  conclusion_iff check_32cd9c7b7453_2 e
example : tests check_32cd9c7b7453_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第四十条（节选）　抢险救灾及其他临时性建筑和农民自建两层以下住宅的勘察、设计活动，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_87475d177329_40 : Rule :=
  ⟨none, "抢险救灾及其他临时性建筑和农民自建两层以下住宅的勘察、设计活动", .exclude, "本条例", false⟩
theorem rule_87475d177329_40 (e : Evidence) :
    review check_87475d177329_40 e = expected check_87475d177329_40 ↔ applies check_87475d177329_40 e :=
  conclusion_iff check_87475d177329_40 e
example : tests check_87475d177329_40 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第二条（节选）　本省行政区域内生物多样性的保护、利用、管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_85c5596222b0_2 : Rule :=
  ⟨some "本省行政区域内", "生物多样性的保护、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_85c5596222b0_2 (e : Evidence) :
    review check_85c5596222b0_2 e = expected check_85c5596222b0_2 ↔ applies check_85c5596222b0_2 e :=
  conclusion_iff check_85c5596222b0_2 e
example : tests check_85c5596222b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二条（节选）　本条例适用于本省行政区域内的电离辐射、电磁辐射污染防治及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_45366ff3a45e_2 : Rule :=
  ⟨some "本省行政区域内", "的电离辐射、电磁辐射污染防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_45366ff3a45e_2 (e : Evidence) :
    review check_45366ff3a45e_2 e = expected check_45366ff3a45e_2 ↔ applies check_45366ff3a45e_2 e :=
  conclusion_iff check_45366ff3a45e_2 e
example : tests check_45366ff3a45e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二条（节选）　本省行政区域内的企业、实行企业化管理的事业单位、民办非企业单位、个体经济组织(以下称用人单位)与职工一方进行集体协商，订立、履行、变更、解除或者终止集体合同适用本条例。
独立分句的直接适用与事项核对
-/
def check_b260650b176f_2 : Rule :=
  ⟨some "本省行政区域内", "的企业、实行企业化管理的事业单位、民办非企业单位、个体经济组织(以下称用人单位)与职工一方进行集体协商，订立、履行、变更、解除或者终止集体合同", .direct, "本条例", false⟩
theorem rule_b260650b176f_2 (e : Evidence) :
    review check_b260650b176f_2 e = expected check_b260650b176f_2 ↔ applies check_b260650b176f_2 e :=
  conclusion_iff check_b260650b176f_2 e
example : tests check_b260650b176f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二条（节选）　县级以上人民代表大会及其常务委员会审查批准预算、预算调整、决算，监督预算执行以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_82d8b8c1f167_2 : Rule :=
  ⟨none, "县级以上人民代表大会及其常务委员会审查批准预算、预算调整、决算，监督预算执行以及相关活动", .direct, "本条例", false⟩
theorem rule_82d8b8c1f167_2 (e : Evidence) :
    review check_82d8b8c1f167_2 e = expected check_82d8b8c1f167_2 ↔ applies check_82d8b8c1f167_2 e :=
  conclusion_iff check_82d8b8c1f167_2 e
example : tests check_82d8b8c1f167_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
