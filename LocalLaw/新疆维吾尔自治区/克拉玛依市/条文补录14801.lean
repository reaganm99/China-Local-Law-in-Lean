import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文节选
第一条（节选）　本规定适用于本市建成区以及建成区外园区、开发区的蚊虫预防控制和环境治理相关活动。
直接适用与事项核对
-/
def check_b112665c6913_1 : Rule :=
  ⟨none, "本市建成区以及建成区外园区、开发区的蚊虫预防控制和环境治理相关活动", .direct, "本规定", false⟩
theorem rule_b112665c6913_1 (e : Evidence) :
    review check_b112665c6913_1 e = expected check_b112665c6913_1 ↔ applies check_b112665c6913_1 e :=
  conclusion_iff check_b112665c6913_1 e
example : tests check_b112665c6913_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
