import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十二条（节选）　城乡规划应当保护反映本地历史文化传承的古镇古村、建筑物、构筑物、名胜古迹、古树名木等，严禁随意拆除和破坏。
义务和禁令分句分别核对
-/
def check_afed4ad3c930_42 : Rule :=
  ⟨⟨"城乡规划", .duty, "保护反映本地历史文化传承的古镇古村、建筑物、构筑物、名胜古迹、古树名木等"⟩, ⟨"", .ban, "随意拆除和破坏"⟩⟩
theorem rule_afed4ad3c930_42 (a b : Evidence) :
    verified check_afed4ad3c930_42.first a (review check_afed4ad3c930_42 a b).1 ∧
    verified check_afed4ad3c930_42.second b (review check_afed4ad3c930_42 a b).2 :=
  verified_pair check_afed4ad3c930_42 a b
example : tests check_afed4ad3c930_42 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
