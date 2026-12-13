import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三条（节选）　本条例适用于高新区的组织和个人，以及高新区外的组织和个人在高新区从事与本条例相关的活动。
本地文件明列的适用事项或地域
-/
def check_83f3af86cb9d_3 : Rule :=
  ⟨none, "高新区的组织和个人，以及高新区外的组织和个人在高新区从事与本条例相关的活动", .direct, "本条例", false⟩
theorem rule_83f3af86cb9d_3 (e : Evidence) :
    review check_83f3af86cb9d_3 e = expected check_83f3af86cb9d_3 ↔ applies check_83f3af86cb9d_3 e :=
  conclusion_iff check_83f3af86cb9d_3 e
example : tests check_83f3af86cb9d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
