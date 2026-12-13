import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二条（节选）　本市行政区域内养犬行为及其管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7b35da58f37a_2 : Rule :=
  ⟨some "本市行政区域内", "养犬行为及其管理活动", .direct, "本条例", false⟩
theorem rule_7b35da58f37a_2 (e : Evidence) :
    review check_7b35da58f37a_2 e = expected check_7b35da58f37a_2 ↔ applies check_7b35da58f37a_2 e :=
  conclusion_iff check_7b35da58f37a_2 e
example : tests check_7b35da58f37a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ff1c158752a9_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_ff1c158752a9_2 (e : Evidence) :
    review check_ff1c158752a9_2 e = expected check_ff1c158752a9_2 ↔ applies check_ff1c158752a9_2 e :=
  conclusion_iff check_ff1c158752a9_2 e
example : tests check_ff1c158752a9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二条（节选）　本条例适用于本市城市、镇规划区内城市绿化的规划、建设、保护、管理等活动。
独立分句的直接适用与事项核对
-/
def check_ff74d3ef57ae_2 : Rule :=
  ⟨none, "本市城市、镇规划区内城市绿化的规划、建设、保护、管理等活动", .direct, "本条例", false⟩
theorem rule_ff74d3ef57ae_2 (e : Evidence) :
    review check_ff74d3ef57ae_2 e = expected check_ff74d3ef57ae_2 ↔ applies check_ff74d3ef57ae_2 e :=
  conclusion_iff check_ff74d3ef57ae_2 e
example : tests check_ff74d3ef57ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第二条（节选）　本市行政区域内无居民海岛保护、利用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f9bcf2b6665a_2 : Rule :=
  ⟨some "本市行政区域内", "无居民海岛保护、利用和管理", .direct, "本条例", false⟩
theorem rule_f9bcf2b6665a_2 (e : Evidence) :
    review check_f9bcf2b6665a_2 e = expected check_f9bcf2b6665a_2 ↔ applies check_f9bcf2b6665a_2 e :=
  conclusion_iff check_f9bcf2b6665a_2 e
example : tests check_f9bcf2b6665a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第三十一条（节选）　非本市户籍的居民以及香港特别行政区、澳门特别行政区、台湾地区居民，华侨，外籍人员在本市献血和医疗临床用血的，参照本条例有关规定执行。
独立分句的参照执行与事项核对
-/
def check_34e2718ac47e_31 : Rule :=
  ⟨none, "非本市户籍的居民以及香港特别行政区、澳门特别行政区、台湾地区居民，华侨，外籍人员在本市献血和医疗临床用血的", .byReference, "本条例有关规定执行", true⟩
theorem rule_34e2718ac47e_31 (e : Evidence) :
    review check_34e2718ac47e_31 e = expected check_34e2718ac47e_31 ↔ applies check_34e2718ac47e_31 e :=
  conclusion_iff check_34e2718ac47e_31 e
example : tests check_34e2718ac47e_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二条（节选）　宁波杭州湾新区（以下简称新区）内相关开发、建设、经营和管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_434b2668630b_2 : Rule :=
  ⟨none, "宁波杭州湾新区（以下简称新区）内相关开发、建设、经营和管理活动", .direct, "本条例", false⟩
theorem rule_434b2668630b_2 (e : Evidence) :
    review check_434b2668630b_2 e = expected check_434b2668630b_2 ↔ applies check_434b2668630b_2 e :=
  conclusion_iff check_434b2668630b_2 e
example : tests check_434b2668630b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
