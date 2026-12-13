import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第二条（节选）　本市行政区域内城市建成区的养犬行为以及相关管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_72061826798d_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区的养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_72061826798d_2 (e : Evidence) :
    review check_72061826798d_2 e = expected check_72061826798d_2 ↔ applies check_72061826798d_2 e :=
  conclusion_iff check_72061826798d_2 e
example : tests check_72061826798d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
