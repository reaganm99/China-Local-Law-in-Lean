import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第二条（节选）　大连市行政区域内的不可移动文物保护，适用本条例。
独立分句的直接适用与事项核对
-/
def check_6d93b3acc809_2 : Rule :=
  ⟨none, "大连市行政区域内的不可移动文物保护", .direct, "本条例", false⟩
theorem rule_6d93b3acc809_2 (e : Evidence) :
    review check_6d93b3acc809_2 e = expected check_6d93b3acc809_2 ↔ applies check_6d93b3acc809_2 e :=
  conclusion_iff check_6d93b3acc809_2 e
example : tests check_6d93b3acc809_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第三条（节选）　本条例适用于本市行政区域医疗卫生设施的规划和建设工作。
独立分句的直接适用与事项核对
-/
def check_4aac768808f1_3 : Rule :=
  ⟨none, "本市行政区域医疗卫生设施的规划和建设工作", .direct, "本条例", false⟩
theorem rule_4aac768808f1_3 (e : Evidence) :
    review check_4aac768808f1_3 e = expected check_4aac768808f1_3 ↔ applies check_4aac768808f1_3 e :=
  conclusion_iff check_4aac768808f1_3 e
example : tests check_4aac768808f1_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
