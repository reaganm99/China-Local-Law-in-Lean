import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第十七条（节选）　禁止吸烟场所内，单位和个人有权要求吸烟者停止吸烟（含电子烟）。
禁令和权利分句分别核对
-/
def check_c2289e226f3f_17 : Rule :=
  ⟨⟨"", .ban, "吸烟场所内"⟩, ⟨"单位和个人", .right, "要求吸烟者停止吸烟（含电子烟）"⟩⟩
theorem rule_c2289e226f3f_17 (a b : Evidence) :
    verified check_c2289e226f3f_17.first a (review check_c2289e226f3f_17 a b).1 ∧
    verified check_c2289e226f3f_17.second b (review check_c2289e226f3f_17 a b).2 :=
  verified_pair check_c2289e226f3f_17 a b
example : tests check_c2289e226f3f_17 =
    [.prohibitedSeen, .exercised, .prohibitedSeen, .unexercised, .notSeen, .exercised, .notSeen, .unexercised, .outside, .exercised,
     .notSeen, .outside, .pending, .exercised, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
