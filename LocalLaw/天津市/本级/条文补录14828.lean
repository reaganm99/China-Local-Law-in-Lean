import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十三条（节选）　禁止在高层民用建筑内使用瓶装液化石油气，禁止在地下建筑内使用液化石油气。
禁令和禁令分句分别核对
-/
def check_cc42897975d9_23 : Rule :=
  ⟨⟨"", .ban, "在高层民用建筑内使用瓶装液化石油气"⟩, ⟨"", .ban, "在地下建筑内使用液化石油气"⟩⟩
theorem rule_cc42897975d9_23 (a b : Evidence) :
    verified check_cc42897975d9_23.first a (review check_cc42897975d9_23 a b).1 ∧
    verified check_cc42897975d9_23.second b (review check_cc42897975d9_23 a b).2 :=
  verified_pair check_cc42897975d9_23 a b
example : tests check_cc42897975d9_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
