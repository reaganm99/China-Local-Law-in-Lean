import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二条（节选）　旗县级以上人民政府对企业国有资产的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f2e590ff8ada_2 : Rule :=
  ⟨none, "旗县级以上人民政府对企业国有资产的监督管理", .direct, "本条例", false⟩
theorem rule_f2e590ff8ada_2 (e : Evidence) :
    review check_f2e590ff8ada_2 e = expected check_f2e590ff8ada_2 ↔ applies check_f2e590ff8ada_2 e :=
  conclusion_iff check_f2e590ff8ada_2 e
example : tests check_f2e590ff8ada_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第二条（节选）　自治区行政区域内公安机关警务辅助人员的招聘、使用、管理监督和保障，适用本条例。
独立分句的直接适用与事项核对
-/
def check_44d81e1be872_2 : Rule :=
  ⟨some "自治区行政区域内", "公安机关警务辅助人员的招聘、使用、管理监督和保障", .direct, "本条例", false⟩
theorem rule_44d81e1be872_2 (e : Evidence) :
    review check_44d81e1be872_2 e = expected check_44d81e1be872_2 ↔ applies check_44d81e1be872_2 e :=
  conclusion_iff check_44d81e1be872_2 e
example : tests check_44d81e1be872_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二条（节选）　对自治区行政区域内的企业、个体经济组织、民办非企业单位等组织(以下简称用人单位)进行劳动保障监察，适用本条例。
独立分句的直接适用与事项核对
-/
def check_84d842b52e57_2 : Rule :=
  ⟨none, "对自治区行政区域内的企业、个体经济组织、民办非企业单位等组织(以下简称用人单位)进行劳动保障监察", .direct, "本条例", false⟩
theorem rule_84d842b52e57_2 (e : Evidence) :
    review check_84d842b52e57_2 e = expected check_84d842b52e57_2 ↔ applies check_84d842b52e57_2 e :=
  conclusion_iff check_84d842b52e57_2 e
example : tests check_84d842b52e57_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第五十二条（节选）　液态废物的污染防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_36263f3e8730_52 : Rule :=
  ⟨none, "液态废物的污染防治", .direct, "本条例", false⟩
theorem rule_36263f3e8730_52 (e : Evidence) :
    review check_36263f3e8730_52 e = expected check_36263f3e8730_52 ↔ applies check_36263f3e8730_52 e :=
  conclusion_iff check_36263f3e8730_52 e
example : tests check_36263f3e8730_52 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二条（节选）　自治区行政区域内地方病的防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d67b3554f5c8_2 : Rule :=
  ⟨some "自治区行政区域内", "地方病的防治", .direct, "本条例", false⟩
theorem rule_d67b3554f5c8_2 (e : Evidence) :
    review check_d67b3554f5c8_2 e = expected check_d67b3554f5c8_2 ↔ applies check_d67b3554f5c8_2 e :=
  conclusion_iff check_d67b3554f5c8_2 e
example : tests check_d67b3554f5c8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二条（节选）　自治区行政区域内城镇基本医疗保险适用本条例。
独立分句的直接适用与事项核对
-/
def check_0900a18a86fb_2 : Rule :=
  ⟨some "自治区行政区域内", "城镇基本医疗保险", .direct, "本条例", false⟩
theorem rule_0900a18a86fb_2 (e : Evidence) :
    review check_0900a18a86fb_2 e = expected check_0900a18a86fb_2 ↔ applies check_0900a18a86fb_2 e :=
  conclusion_iff check_0900a18a86fb_2 e
example : tests check_0900a18a86fb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第二十条（节选）　苏木乡镇人民政府和街道办事处实施赋权清单中行政处罚之外的其他行政执法行为，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_498c1b783817_20 : Rule :=
  ⟨none, "苏木乡镇人民政府和街道办事处实施赋权清单中行政处罚之外的其他行政执法行为", .byReference, "本条例执行", false⟩
theorem rule_498c1b783817_20 (e : Evidence) :
    review check_498c1b783817_20 e = expected check_498c1b783817_20 ↔ applies check_498c1b783817_20 e :=
  conclusion_iff check_498c1b783817_20 e
example : tests check_498c1b783817_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二条（节选）　自治区行政区域内根据国防需要平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d6f02c8458f9_2 : Rule :=
  ⟨some "自治区行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_d6f02c8458f9_2 (e : Evidence) :
    review check_d6f02c8458f9_2 e = expected check_d6f02c8458f9_2 ↔ applies check_d6f02c8458f9_2 e :=
  conclusion_iff check_d6f02c8458f9_2 e
example : tests check_d6f02c8458f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二条（节选）　在自治区行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障和无线电监测，以及相关监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d214ececace4_2 : Rule :=
  ⟨some "在自治区行政区域内", "使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障和无线电监测，以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_d214ececace4_2 (e : Evidence) :
    review check_d214ececace4_2 e = expected check_d214ececace4_2 ↔ applies check_d214ececace4_2 e :=
  conclusion_iff check_d214ececace4_2 e
example : tests check_d214ececace4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二条（节选）　在自治区行政区域内从事林木种质资源保护、林木品种选育、引进，林木种子生产、经营使用和管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_740fc5c5dd7d_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事林木种质资源保护、林木品种选育、引进，林木种子生产、经营使用和管理等活动", .direct, "本条例", false⟩
theorem rule_740fc5c5dd7d_2 (e : Evidence) :
    review check_740fc5c5dd7d_2 e = expected check_740fc5c5dd7d_2 ↔ applies check_740fc5c5dd7d_2 e :=
  conclusion_iff check_740fc5c5dd7d_2 e
example : tests check_740fc5c5dd7d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二条（节选）　在自治区行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_83290b3f8b79_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事档案收集、整理、保护、利用、信息化建设及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_83290b3f8b79_2 (e : Evidence) :
    review check_83290b3f8b79_2 e = expected check_83290b3f8b79_2 ↔ applies check_83290b3f8b79_2 e :=
  conclusion_iff check_83290b3f8b79_2 e
example : tests check_83290b3f8b79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第三条（节选）　自治区行政区域内特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9e1afc177b30_3 : Rule :=
  ⟨some "自治区行政区域内", "特种设备的生产（包括设计、制造、安装、改造、修理）、经营、使用、检验、检测和特种设备安全的监督管理", .direct, "本条例", false⟩
theorem rule_9e1afc177b30_3 (e : Evidence) :
    review check_9e1afc177b30_3 e = expected check_9e1afc177b30_3 ↔ applies check_9e1afc177b30_3 e :=
  conclusion_iff check_9e1afc177b30_3 e
example : tests check_9e1afc177b30_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二条（节选）　自治区行政区域内从事畜禽屠宰活动及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d307f81e550e_2 : Rule :=
  ⟨some "自治区行政区域内", "从事畜禽屠宰活动及其监督管理", .direct, "本条例", false⟩
theorem rule_d307f81e550e_2 (e : Evidence) :
    review check_d307f81e550e_2 e = expected check_d307f81e550e_2 ↔ applies check_d307f81e550e_2 e :=
  conclusion_iff check_d307f81e550e_2 e
example : tests check_d307f81e550e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二条（节选）　在自治区行政区域内从事公民心理健康促进、精神障碍预防和治疗、精神障碍患者康复以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b498fa8ea938_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事公民心理健康促进、精神障碍预防和治疗、精神障碍患者康复以及相关管理活动", .direct, "本条例", false⟩
theorem rule_b498fa8ea938_2 (e : Evidence) :
    review check_b498fa8ea938_2 e = expected check_b498fa8ea938_2 ↔ applies check_b498fa8ea938_2 e :=
  conclusion_iff check_b498fa8ea938_2 e
example : tests check_b498fa8ea938_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第二条（节选）　自治区行政区域内重要经济目标的防护管理工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_460ee8a1af61_2 : Rule :=
  ⟨some "自治区行政区域内", "重要经济目标的防护管理工作", .direct, "本条例", false⟩
theorem rule_460ee8a1af61_2 (e : Evidence) :
    review check_460ee8a1af61_2 e = expected check_460ee8a1af61_2 ↔ applies check_460ee8a1af61_2 e :=
  conclusion_iff check_460ee8a1af61_2 e
example : tests check_460ee8a1af61_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
