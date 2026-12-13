import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二条（节选）　本市行政区域内林地（不含城市园林绿地）的保护和利用管理，适用本条例。
文内指定范围与直接适用
-/
def check_2e959ad86fb5_2 : Rule :=
  ⟨none, "本市行政区域内林地（不含城市园林绿地）的保护和利用管理", .direct, "本条例", false⟩
theorem rule_2e959ad86fb5_2 (e : Evidence) :
    review check_2e959ad86fb5_2 e = expected check_2e959ad86fb5_2 ↔ applies check_2e959ad86fb5_2 e :=
  conclusion_iff check_2e959ad86fb5_2 e
example : tests check_2e959ad86fb5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
