import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十七条（节选）　任何单位和个人，不得歪曲、贬损六堡茶文化，禁止侵占、破坏列入六堡茶文化保护名录的文化资源。
禁令和禁令分句分别核对
-/
def check_679791455ea8_17 : Rule :=
  ⟨⟨"任何单位和个人，", .ban, "歪曲、贬损六堡茶文化"⟩, ⟨"", .ban, "侵占、破坏列入六堡茶文化保护名录的文化资源"⟩⟩
theorem rule_679791455ea8_17 (a b : Evidence) :
    verified check_679791455ea8_17.first a (review check_679791455ea8_17 a b).1 ∧
    verified check_679791455ea8_17.second b (review check_679791455ea8_17 a b).2 :=
  verified_pair check_679791455ea8_17 a b
example : tests check_679791455ea8_17 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
