import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十一条（节选）　法规的修改和废止程序，适用本条例的有关规定。
文内指定范围与直接适用
-/
def check_f3155e3327e6_71 : Rule :=
  ⟨none, "法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_f3155e3327e6_71 (e : Evidence) :
    review check_f3155e3327e6_71 e = expected check_f3155e3327e6_71 ↔ applies check_f3155e3327e6_71 e :=
  conclusion_iff check_f3155e3327e6_71 e
example : tests check_f3155e3327e6_71 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
