import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二条（节选）　本市行政区域内养犬、犬只经营以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_16c8fa65eeb1_2 : Rule :=
  ⟨some "本市行政区域内", "养犬、犬只经营以及相关管理活动", .direct, "本条例", false⟩
theorem rule_16c8fa65eeb1_2 (e : Evidence) :
    review check_16c8fa65eeb1_2 e = expected check_16c8fa65eeb1_2 ↔ applies check_16c8fa65eeb1_2 e :=
  conclusion_iff check_16c8fa65eeb1_2 e
example : tests check_16c8fa65eeb1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二条（节选）　连云港石化产业基地（以下简称石化产业基地）及其产业链延伸发展区、配套服务区、徐圩港区的规划、建设、管理和服务，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b1fcfe8310a3_2 : Rule :=
  ⟨none, "连云港石化产业基地（以下简称石化产业基地）及其产业链延伸发展区、配套服务区、徐圩港区的规划、建设、管理和服务", .direct, "本条例", false⟩
theorem rule_b1fcfe8310a3_2 (e : Evidence) :
    review check_b1fcfe8310a3_2 e = expected check_b1fcfe8310a3_2 ↔ applies check_b1fcfe8310a3_2 e :=
  conclusion_iff check_b1fcfe8310a3_2 e
example : tests check_b1fcfe8310a3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
