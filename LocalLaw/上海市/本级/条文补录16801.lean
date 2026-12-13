import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第二条（节选）　本市公共场所的控制吸烟工作（以下简称控烟工作）适用本条例。
独立分句的直接适用与事项核对
-/
def check_e3130a318148_2 : Rule :=
  ⟨none, "本市公共场所的控制吸烟工作（以下简称控烟工作）", .direct, "本条例", false⟩
theorem rule_e3130a318148_2 (e : Evidence) :
    review check_e3130a318148_2 e = expected check_e3130a318148_2 ↔ applies check_e3130a318148_2 e :=
  conclusion_iff check_e3130a318148_2 e
example : tests check_e3130a318148_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改、废止、解释及其相关活动。
独立分句的直接适用与事项核对
-/
def check_46784262d050_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止、解释及其相关活动", .direct, "本条例", false⟩
theorem rule_46784262d050_2 (e : Evidence) :
    review check_46784262d050_2 e = expected check_46784262d050_2 ↔ applies check_46784262d050_2 e :=
  conclusion_iff check_46784262d050_2 e
example : tests check_46784262d050_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二条（节选）　本市行政区域内的经营者开展单用途预付消费卡（以下简称单用途卡）经营活动及其监督管理，适用本规定。
独立分句的直接适用与事项核对
-/
def check_99fe222c87bb_2 : Rule :=
  ⟨some "本市行政区域内", "的经营者开展单用途预付消费卡（以下简称单用途卡）经营活动及其监督管理", .direct, "本规定", false⟩
theorem rule_99fe222c87bb_2 (e : Evidence) :
    review check_99fe222c87bb_2 e = expected check_99fe222c87bb_2 ↔ applies check_99fe222c87bb_2 e :=
  conclusion_iff check_99fe222c87bb_2 e
example : tests check_99fe222c87bb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二条（节选）　本市城乡规划的制定、实施、修改、监督检查以及相关城乡建设活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f9563f9fdfd6_2 : Rule :=
  ⟨none, "本市城乡规划的制定、实施、修改、监督检查以及相关城乡建设活动", .direct, "本条例", false⟩
theorem rule_f9563f9fdfd6_2 (e : Evidence) :
    review check_f9563f9fdfd6_2 e = expected check_f9563f9fdfd6_2 ↔ applies check_f9563f9fdfd6_2 e :=
  conclusion_iff check_f9563f9fdfd6_2 e
example : tests check_f9563f9fdfd6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第六十五条（节选）　医疗机构开展院前急救医疗服务的，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_28c4a859cadc_65 : Rule :=
  ⟨none, "医疗机构开展院前急救医疗服务的", .byReference, "本条例执行", false⟩
theorem rule_28c4a859cadc_65 (e : Evidence) :
    review check_28c4a859cadc_65 e = expected check_28c4a859cadc_65 ↔ applies check_28c4a859cadc_65 e :=
  conclusion_iff check_28c4a859cadc_65 e
example : tests check_28c4a859cadc_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二条（节选）　本市行政区域内面向社会接受委托从事检验检测以及相关的监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7efc45a17005_2 : Rule :=
  ⟨some "本市行政区域内", "面向社会接受委托从事检验检测以及相关的监督管理活动", .direct, "本条例", false⟩
theorem rule_7efc45a17005_2 (e : Evidence) :
    review check_7efc45a17005_2 e = expected check_7efc45a17005_2 ↔ applies check_7efc45a17005_2 e :=
  conclusion_iff check_7efc45a17005_2 e
example : tests check_7efc45a17005_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二条（节选）　凡经中华人民共和国国务院批准、在上海市设立的经济技术开发区（以下简称开发区），均适用本条例。
独立分句的直接适用与事项核对
-/
def check_7e9c7fa3b794_2 : Rule :=
  ⟨none, "凡经中华人民共和国国务院批准、在上海市设立的经济技术开发区（以下简称开发区）", .direct, "本条例", false⟩
theorem rule_7e9c7fa3b794_2 (e : Evidence) :
    review check_7e9c7fa3b794_2 e = expected check_7e9c7fa3b794_2 ↔ applies check_7e9c7fa3b794_2 e :=
  conclusion_iff check_7e9c7fa3b794_2 e
example : tests check_7e9c7fa3b794_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三条（节选）　本条例适用于本市范围内有职业危害因素作业（以下简称有害作业）的企业、事业单位和个体经济组织（以下统称单位）以及从事有害作业的劳动者。
独立分句的直接适用与事项核对
-/
def check_7e65e32e17f3_3 : Rule :=
  ⟨none, "本市范围内有职业危害因素作业（以下简称有害作业）的企业、事业单位和个体经济组织（以下统称单位）以及从事有害作业的劳动者", .direct, "本条例", false⟩
theorem rule_7e65e32e17f3_3 (e : Evidence) :
    review check_7e65e32e17f3_3 e = expected check_7e65e32e17f3_3 ↔ applies check_7e65e32e17f3_3 e :=
  conclusion_iff check_7e65e32e17f3_3 e
example : tests check_7e65e32e17f3_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二条（节选）　本条例适用于本市行政区域内的道路运输经营及其管理活动。
独立分句的直接适用与事项核对
-/
def check_2306ce51d710_2 : Rule :=
  ⟨some "本市行政区域内", "的道路运输经营及其管理活动", .direct, "本条例", false⟩
theorem rule_2306ce51d710_2 (e : Evidence) :
    review check_2306ce51d710_2 e = expected check_2306ce51d710_2 ↔ applies check_2306ce51d710_2 e :=
  conclusion_iff check_2306ce51d710_2 e
example : tests check_2306ce51d710_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二条（节选）　在本市行政区域内从事野生动物保护及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_60f84f94d5f0_2 : Rule :=
  ⟨some "在本市行政区域内", "从事野生动物保护及相关活动", .direct, "本条例", false⟩
theorem rule_60f84f94d5f0_2 (e : Evidence) :
    review check_60f84f94d5f0_2 e = expected check_60f84f94d5f0_2 ↔ applies check_60f84f94d5f0_2 e :=
  conclusion_iff check_60f84f94d5f0_2 e
example : tests check_60f84f94d5f0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
