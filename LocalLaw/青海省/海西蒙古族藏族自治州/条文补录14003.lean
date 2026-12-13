import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第二条（节选）　本条例适用于木里矿区范围内的生态环境保护及其监督管理活动。
直接适用与事项核对
-/
def check_7316a843c8e0_2 : Rule :=
  ⟨none, "木里矿区范围内的生态环境保护及其监督管理活动", .direct, "本条例", false⟩
theorem rule_7316a843c8e0_2 (e : Evidence) :
    review check_7316a843c8e0_2 e = expected check_7316a843c8e0_2 ↔ applies check_7316a843c8e0_2 e :=
  conclusion_iff check_7316a843c8e0_2 e
example : tests check_7316a843c8e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
