import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二条（节选）　本条例适用于中国(湖北)自由贸易试验区(以下简称自贸试验区)的建设和管理。
独立分句的直接适用与事项核对
-/
def check_42a3bf1a96dd_2 : Rule :=
  ⟨none, "中国(湖北)自由贸易试验区(以下简称自贸试验区)的建设和管理", .direct, "本条例", false⟩
theorem rule_42a3bf1a96dd_2 (e : Evidence) :
    review check_42a3bf1a96dd_2 e = expected check_42a3bf1a96dd_2 ↔ applies check_42a3bf1a96dd_2 e :=
  conclusion_iff check_42a3bf1a96dd_2 e
example : tests check_42a3bf1a96dd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第二条（节选）　本条例适用于本省行政区域内的中医药医疗、预防、保健、科研、教育、文化、产业及其监督管理。
独立分句的直接适用与事项核对
-/
def check_b4d0975baf0a_2 : Rule :=
  ⟨some "本省行政区域内", "的中医药医疗、预防、保健、科研、教育、文化、产业及其监督管理", .direct, "本条例", false⟩
theorem rule_b4d0975baf0a_2 (e : Evidence) :
    review check_b4d0975baf0a_2 e = expected check_b4d0975baf0a_2 ↔ applies check_b4d0975baf0a_2 e :=
  conclusion_iff check_b4d0975baf0a_2 e
example : tests check_b4d0975baf0a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释省本级地方性法规，批准设区的市、自治州的人民代表大会及其常务委员会通过的地方性法规和自治州、自治县人民代表大会通过的自治条例、单行条例，以及相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_52bf21deac90_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释省本级地方性法规，批准设区的市、自治州的人民代表大会及其常务委员会通过的地方性法规和自治州、自治县人民代表大会通过的自治条例、单行条例，以及相关立法活动", .direct, "本条例", false⟩
theorem rule_52bf21deac90_2 (e : Evidence) :
    review check_52bf21deac90_2 e = expected check_52bf21deac90_2 ↔ applies check_52bf21deac90_2 e :=
  conclusion_iff check_52bf21deac90_2 e
example : tests check_52bf21deac90_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二条（节选）　本条例适用于本省乡（镇）、村、组农村集体经济组织资产（以下简称农村集体资产）的管理。
独立分句的直接适用与事项核对
-/
def check_bf2ee9bb75b2_2 : Rule :=
  ⟨none, "本省乡（镇）、村、组农村集体经济组织资产（以下简称农村集体资产）的管理", .direct, "本条例", false⟩
theorem rule_bf2ee9bb75b2_2 (e : Evidence) :
    review check_bf2ee9bb75b2_2 e = expected check_bf2ee9bb75b2_2 ↔ applies check_bf2ee9bb75b2_2 e :=
  conclusion_iff check_bf2ee9bb75b2_2 e
example : tests check_bf2ee9bb75b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三条（节选）　本条例适用于本省行政区域内平时征集公民服现役的工作。
独立分句的直接适用与事项核对
-/
def check_968c326561c4_3 : Rule :=
  ⟨some "本省行政区域内", "平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_968c326561c4_3 (e : Evidence) :
    review check_968c326561c4_3 e = expected check_968c326561c4_3 ↔ applies check_968c326561c4_3 e :=
  conclusion_iff check_968c326561c4_3 e
example : tests check_968c326561c4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二条（节选）　本条例适用于在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关保障和监督管理活动等。
独立分句的直接适用与事项核对
-/
def check_f4f7a9a06d81_2 : Rule :=
  ⟨some "在本省行政区域内", "使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关保障和监督管理活动等", .direct, "本条例", false⟩
theorem rule_f4f7a9a06d81_2 (e : Evidence) :
    review check_f4f7a9a06d81_2 e = expected check_f4f7a9a06d81_2 ↔ applies check_f4f7a9a06d81_2 e :=
  conclusion_iff check_f4f7a9a06d81_2 e
example : tests check_f4f7a9a06d81_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二条（节选）　本条例适用于本省行政区域内水路交通规划，航道和港口建设、养护、保护，港口和水路运输经营，水上交通安全和环保及其监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_9e49b8e8a7f1_2 : Rule :=
  ⟨some "本省行政区域内", "水路交通规划，航道和港口建设、养护、保护，港口和水路运输经营，水上交通安全和环保及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_9e49b8e8a7f1_2 (e : Evidence) :
    review check_9e49b8e8a7f1_2 e = expected check_9e49b8e8a7f1_2 ↔ applies check_9e49b8e8a7f1_2 e :=
  conclusion_iff check_9e49b8e8a7f1_2 e
example : tests check_9e49b8e8a7f1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二条（节选）　本省行政区域内的流动人口服务和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_176346ce7c47_2 : Rule :=
  ⟨some "本省行政区域内", "的流动人口服务和管理", .direct, "本条例", false⟩
theorem rule_176346ce7c47_2 (e : Evidence) :
    review check_176346ce7c47_2 e = expected check_176346ce7c47_2 ↔ applies check_176346ce7c47_2 e :=
  conclusion_iff check_176346ce7c47_2 e
example : tests check_176346ce7c47_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第二条（节选）　本省行政区域内燃气的规划建设、应急保障、经营服务、使用、设施保护、安全事故预防与处置及相关监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1b1bd60fbc4c_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划建设、应急保障、经营服务、使用、设施保护、安全事故预防与处置及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_1b1bd60fbc4c_2 (e : Evidence) :
    review check_1b1bd60fbc4c_2 e = expected check_1b1bd60fbc4c_2 ↔ applies check_1b1bd60fbc4c_2 e :=
  conclusion_iff check_1b1bd60fbc4c_2 e
example : tests check_1b1bd60fbc4c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
