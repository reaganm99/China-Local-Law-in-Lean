import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第二条（节选）　本条例适用于经国务院批准设立的杭州之江国家旅游度假区（以下简称度假区）。
本地文件明列的适用事项或地域
-/
def check_c878bac02b72_2 : Rule :=
  ⟨none, "经国务院批准设立的杭州之江国家旅游度假区（以下简称度假区）", .direct, "本条例", false⟩
theorem rule_c878bac02b72_2 (e : Evidence) :
    review check_c878bac02b72_2 e = expected check_c878bac02b72_2 ↔ applies check_c878bac02b72_2 e :=
  conclusion_iff check_c878bac02b72_2 e
example : tests check_c878bac02b72_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（杭州）跨境电子商务综合试验区（以下简称杭州跨境电商综试区）。
本地文件明列的适用事项或地域
-/
def check_1397956036ca_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（杭州）跨境电子商务综合试验区（以下简称杭州跨境电商综试区）", .direct, "本条例", false⟩
theorem rule_1397956036ca_2 (e : Evidence) :
    review check_1397956036ca_2 e = expected check_1397956036ca_2 ↔ applies check_1397956036ca_2 e :=
  conclusion_iff check_1397956036ca_2 e
example : tests check_1397956036ca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
