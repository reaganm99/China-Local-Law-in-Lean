import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第二条（节选）　自治区行政区域内公安机关警务辅助人员的招聘使用、管理监督、职业保障等适用本条例。
独立分句的直接适用与事项核对
-/
def check_07d966e92372_2 : Rule :=
  ⟨some "自治区行政区域内", "公安机关警务辅助人员的招聘使用、管理监督、职业保障等", .direct, "本条例", false⟩
theorem rule_07d966e92372_2 (e : Evidence) :
    review check_07d966e92372_2 e = expected check_07d966e92372_2 ↔ applies check_07d966e92372_2 e :=
  conclusion_iff check_07d966e92372_2 e
example : tests check_07d966e92372_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二条（节选）　自治区行政区域内固体废物污染环境的防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8ec04bb8721f_2 : Rule :=
  ⟨some "自治区行政区域内", "固体废物污染环境的防治", .direct, "本条例", false⟩
theorem rule_8ec04bb8721f_2 (e : Evidence) :
    review check_8ec04bb8721f_2 e = expected check_8ec04bb8721f_2 ↔ applies check_8ec04bb8721f_2 e :=
  conclusion_iff check_8ec04bb8721f_2 e
example : tests check_8ec04bb8721f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二条（节选）　在自治区行政区域内从事农作物、林木、草种质资源保护利用、品种选育、引种、示范、推广、储备和种子生产经营、使用、监督管理等活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_ff32757226c4_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事农作物、林木、草种质资源保护利用、品种选育、引种、示范、推广、储备和种子生产经营、使用、监督管理等活动", .direct, "本办法", false⟩
theorem rule_ff32757226c4_2 (e : Evidence) :
    review check_ff32757226c4_2 e = expected check_ff32757226c4_2 ↔ applies check_ff32757226c4_2 e :=
  conclusion_iff check_ff32757226c4_2 e
example : tests check_ff32757226c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二条（节选）　在自治区行政区域内从事预防和减轻干旱灾害的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_cc96109000b4_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事预防和减轻干旱灾害的活动", .direct, "本条例", false⟩
theorem rule_cc96109000b4_2 (e : Evidence) :
    review check_cc96109000b4_2 e = expected check_cc96109000b4_2 ↔ applies check_cc96109000b4_2 e :=
  conclusion_iff check_cc96109000b4_2 e
example : tests check_cc96109000b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第三条（节选）　自治区行政区域内民用机场规划用地保护、民用机场净空保护、民用机场电磁环境保护、民用机场设施设备保护、民用机场公共秩序管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_655d09f74285_3 : Rule :=
  ⟨some "自治区行政区域内", "民用机场规划用地保护、民用机场净空保护、民用机场电磁环境保护、民用机场设施设备保护、民用机场公共秩序管理", .direct, "本条例", false⟩
theorem rule_655d09f74285_3 (e : Evidence) :
    review check_655d09f74285_3 e = expected check_655d09f74285_3 ↔ applies check_655d09f74285_3 e :=
  conclusion_iff check_655d09f74285_3 e
example : tests check_655d09f74285_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二条（节选）　本条例适用于自治区行政区域内的企业、事业单位、民办非企业单位及其他经济组织（以下简称企事业单位）。
独立分句的直接适用与事项核对
-/
def check_573444d651a1_2 : Rule :=
  ⟨some "自治区行政区域内", "的企业、事业单位、民办非企业单位及其他经济组织（以下简称企事业单位）", .direct, "本条例", false⟩
theorem rule_573444d651a1_2 (e : Evidence) :
    review check_573444d651a1_2 e = expected check_573444d651a1_2 ↔ applies check_573444d651a1_2 e :=
  conclusion_iff check_573444d651a1_2 e
example : tests check_573444d651a1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二条（节选）　在自治区行政区域内从事药品研制、生产、经营、使用和监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_bcd8c72adc58_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事药品研制、生产、经营、使用和监督管理活动", .direct, "本条例", false⟩
theorem rule_bcd8c72adc58_2 (e : Evidence) :
    review check_bcd8c72adc58_2 e = expected check_bcd8c72adc58_2 ↔ applies check_bcd8c72adc58_2 e :=
  conclusion_iff check_bcd8c72adc58_2 e
example : tests check_bcd8c72adc58_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二条（节选）　县级以上人民代表大会及其常务委员会对预算的审查监督活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_fff913ea8e78_2 : Rule :=
  ⟨none, "县级以上人民代表大会及其常务委员会对预算的审查监督活动", .direct, "本条例", false⟩
theorem rule_fff913ea8e78_2 (e : Evidence) :
    review check_fff913ea8e78_2 e = expected check_fff913ea8e78_2 ↔ applies check_fff913ea8e78_2 e :=
  conclusion_iff check_fff913ea8e78_2 e
example : tests check_fff913ea8e78_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
