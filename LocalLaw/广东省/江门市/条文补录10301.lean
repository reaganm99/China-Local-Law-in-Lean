import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第十五条（节选）　（三）收看、收听视听资料时，应当控制音量，不得干扰他人。
义务和禁令分句分别核对
-/
def check_a3288ac936e8_15 : Rule :=
  ⟨⟨"（三）收看、收听视听资料时，", .duty, "控制音量"⟩, ⟨"", .ban, "干扰他人"⟩⟩
theorem rule_a3288ac936e8_15 (a b : Evidence) :
    verified check_a3288ac936e8_15.first a (review check_a3288ac936e8_15 a b).1 ∧
    verified check_a3288ac936e8_15.second b (review check_a3288ac936e8_15 a b).2 :=
  verified_pair check_a3288ac936e8_15 a b
example : tests check_a3288ac936e8_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
