import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第九条（节选）　任何单位、组织、个人都有依法保护传统村落的义务，有权对传统村落的保护和利用提出意见和建议，有权对破坏、损害传统村落的行为进行劝阻和举报。
权利和权利分句分别核对
-/
def check_654e8fc2e62e_9 : Rule :=
  ⟨⟨"任何单位、组织、个人都有依法保护传统村落的义务，", .right, "对传统村落的保护和利用提出意见和建议"⟩, ⟨"", .right, "对破坏、损害传统村落的行为进行劝阻和举报"⟩⟩
theorem rule_654e8fc2e62e_9 (a b : Evidence) :
    verified check_654e8fc2e62e_9.first a (review check_654e8fc2e62e_9 a b).1 ∧
    verified check_654e8fc2e62e_9.second b (review check_654e8fc2e62e_9 a b).2 :=
  verified_pair check_654e8fc2e62e_9 a b
example : tests check_654e8fc2e62e_9 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
