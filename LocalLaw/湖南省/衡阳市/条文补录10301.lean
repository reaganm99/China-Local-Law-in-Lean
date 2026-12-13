import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十五条（节选）　任何单位和个人不得阻挠、妨碍他人正常使用公共泊车位、休憩设施等公共资源，不得在道路或者其他公共场所私划泊车位，并收取费用。
禁令和禁令分句分别核对
-/
def check_9713ae27cae4_15 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "阻挠、妨碍他人正常使用公共泊车位、休憩设施等公共资源"⟩, ⟨"", .ban, "在道路或者其他公共场所私划泊车位，并收取费用"⟩⟩
theorem rule_9713ae27cae4_15 (a b : Evidence) :
    verified check_9713ae27cae4_15.first a (review check_9713ae27cae4_15 a b).1 ∧
    verified check_9713ae27cae4_15.second b (review check_9713ae27cae4_15 a b).2 :=
  verified_pair check_9713ae27cae4_15 a b
example : tests check_9713ae27cae4_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
