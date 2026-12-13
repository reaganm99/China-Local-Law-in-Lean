import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第十四条（节选）　禁止在依法划定的排污区范围外设置排污口或者排污暗管，禁止污水直排入海。
禁令和禁令分句分别核对
-/
def check_f3bf2095b7ad_14 : Rule :=
  ⟨⟨"", .ban, "在依法划定的排污区范围外设置排污口或者排污暗管"⟩, ⟨"", .ban, "污水直排入海"⟩⟩
theorem rule_f3bf2095b7ad_14 (a b : Evidence) :
    verified check_f3bf2095b7ad_14.first a (review check_f3bf2095b7ad_14 a b).1 ∧
    verified check_f3bf2095b7ad_14.second b (review check_f3bf2095b7ad_14 a b).2 :=
  verified_pair check_f3bf2095b7ad_14 a b
example : tests check_f3bf2095b7ad_14 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
