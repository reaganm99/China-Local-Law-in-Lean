import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十三条（节选）　严禁倒卖牟利，严禁卖给或者赠送给外国人。
禁令和禁令分句分别核对
-/
def check_0a6927abf77a_23 : Rule :=
  ⟨⟨"", .ban, "倒卖牟利"⟩, ⟨"", .ban, "卖给或者赠送给外国人"⟩⟩
theorem rule_0a6927abf77a_23 (a b : Evidence) :
    verified check_0a6927abf77a_23.first a (review check_0a6927abf77a_23 a b).1 ∧
    verified check_0a6927abf77a_23.second b (review check_0a6927abf77a_23 a b).2 :=
  verified_pair check_0a6927abf77a_23 a b
example : tests check_0a6927abf77a_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
