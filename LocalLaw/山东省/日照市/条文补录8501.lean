import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二条（节选）　在日照海域内从事航行、停泊、作业以及其他与海上交通安全相关的活动，适用本条例。
直接适用与事项核对
-/
def check_7d936bc43c44_2 : Rule :=
  ⟨none, "在日照海域内从事航行、停泊、作业以及其他与海上交通安全相关的活动", .direct, "本条例", false⟩
theorem rule_7d936bc43c44_2 (e : Evidence) :
    review check_7d936bc43c44_2 e = expected check_7d936bc43c44_2 ↔ applies check_7d936bc43c44_2 e :=
  conclusion_iff check_7d936bc43c44_2 e
example : tests check_7d936bc43c44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二条（节选）　本条例适用于本市管辖海域内海洋牧场的规划建设、经营管理、生态保护和监督管理等相关活动。
直接适用与事项核对
-/
def check_8be92b1744b7_2 : Rule :=
  ⟨none, "本市管辖海域内海洋牧场的规划建设、经营管理、生态保护和监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_8be92b1744b7_2 (e : Evidence) :
    review check_8be92b1744b7_2 e = expected check_8be92b1744b7_2 ↔ applies check_8be92b1744b7_2 e :=
  conclusion_iff check_8be92b1744b7_2 e
example : tests check_8be92b1744b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二条（节选）　本条例适用于阳光海岸范围内从事规划建设、资源管护、生态修复、污染防治和经营管理等与生态保护有关的活动。
直接适用与事项核对
-/
def check_1fb9812f3fb9_2 : Rule :=
  ⟨none, "阳光海岸范围内从事规划建设、资源管护、生态修复、污染防治和经营管理等与生态保护有关的活动", .direct, "本条例", false⟩
theorem rule_1fb9812f3fb9_2 (e : Evidence) :
    review check_1fb9812f3fb9_2 e = expected check_1fb9812f3fb9_2 ↔ applies check_1fb9812f3fb9_2 e :=
  conclusion_iff check_1fb9812f3fb9_2 e
example : tests check_1fb9812f3fb9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
