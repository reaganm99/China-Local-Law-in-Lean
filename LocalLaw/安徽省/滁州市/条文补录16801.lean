import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二条（节选）　本条例适用于琅琊山风景名胜区（以下简称风景名胜区）的规划、建设、保护、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_a247c38206bb_2 : Rule :=
  ⟨none, "琅琊山风景名胜区（以下简称风景名胜区）的规划、建设、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_a247c38206bb_2 (e : Evidence) :
    review check_a247c38206bb_2 e = expected check_a247c38206bb_2 ↔ applies check_a247c38206bb_2 e :=
  conclusion_iff check_a247c38206bb_2 e
example : tests check_a247c38206bb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
