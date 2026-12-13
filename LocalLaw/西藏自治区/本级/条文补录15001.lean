import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二条（节选）　蜂的资源保护利用和生产经营，适用本办法有关规定。
直接适用与事项核对
-/
def check_ba9b2324490a_2 : Rule :=
  ⟨none, "蜂的资源保护利用和生产经营", .direct, "本办法有关规定", true⟩
theorem rule_ba9b2324490a_2 (e : Evidence) :
    review check_ba9b2324490a_2 e = expected check_ba9b2324490a_2 ↔ applies check_ba9b2324490a_2 e :=
  conclusion_iff check_ba9b2324490a_2 e
example : tests check_ba9b2324490a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
