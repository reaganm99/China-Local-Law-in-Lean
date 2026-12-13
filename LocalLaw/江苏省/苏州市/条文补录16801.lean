import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二条（节选）　市人民代表大会和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止和解释地方性法规以及其他立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7b2fa61a8f39_2 : Rule :=
  ⟨none, "市人民代表大会和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止和解释地方性法规以及其他立法活动", .direct, "本条例", false⟩
theorem rule_7b2fa61a8f39_2 (e : Evidence) :
    review check_7b2fa61a8f39_2 e = expected check_7b2fa61a8f39_2 ↔ applies check_7b2fa61a8f39_2 e :=
  conclusion_iff check_7b2fa61a8f39_2 e
example : tests check_7b2fa61a8f39_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二条（节选）　在本市行政区域内从事湿地保护、修复、利用及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e1a12cb1528a_2 : Rule :=
  ⟨some "在本市行政区域内", "从事湿地保护、修复、利用及相关管理活动", .direct, "本条例", false⟩
theorem rule_e1a12cb1528a_2 (e : Evidence) :
    review check_e1a12cb1528a_2 e = expected check_e1a12cb1528a_2 ↔ applies check_e1a12cb1528a_2 e :=
  conclusion_iff check_e1a12cb1528a_2 e
example : tests check_e1a12cb1528a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二条（节选）　阳澄湖水源水质保护区（以下简称保护区）范围内的饮用水水源保护和水污染防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_82c769c05924_2 : Rule :=
  ⟨none, "阳澄湖水源水质保护区（以下简称保护区）范围内的饮用水水源保护和水污染防治", .direct, "本条例", false⟩
theorem rule_82c769c05924_2 (e : Evidence) :
    review check_82c769c05924_2 e = expected check_82c769c05924_2 ↔ applies check_82c769c05924_2 e :=
  conclusion_iff check_82c769c05924_2 e
example : tests check_82c769c05924_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
