import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第二条（节选）　本市行政区域内的居住出租房屋安全管理适用本规定。
独立分句的直接适用与事项核对
-/
def check_b2492acd9a8e_2 : Rule :=
  ⟨some "本市行政区域内", "的居住出租房屋安全管理", .direct, "本规定", false⟩
theorem rule_b2492acd9a8e_2 (e : Evidence) :
    review check_b2492acd9a8e_2 e = expected check_b2492acd9a8e_2 ↔ applies check_b2492acd9a8e_2 e :=
  conclusion_iff check_b2492acd9a8e_2 e
example : tests check_b2492acd9a8e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第二条（节选）　本条例适用于长潭水库饮用水水源（以下简称饮用水水源）保护及其相关管理工作。
独立分句的直接适用与事项核对
-/
def check_b34c6488b7fd_2 : Rule :=
  ⟨none, "长潭水库饮用水水源（以下简称饮用水水源）保护及其相关管理工作", .direct, "本条例", false⟩
theorem rule_b34c6488b7fd_2 (e : Evidence) :
    review check_b34c6488b7fd_2 e = expected check_b34c6488b7fd_2 ↔ applies check_b34c6488b7fd_2 e :=
  conclusion_iff check_b34c6488b7fd_2 e
example : tests check_b34c6488b7fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
