import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十二条（节选）　天然林保护专项资金和依法设立的森林生态效益补偿基金必须专款专用，任何单位和个人不得挪用、挤占，审计部门应定期进行审计监督。
义务和禁令分句分别核对
-/
def check_0b15e21c1158_32 : Rule :=
  ⟨⟨"天然林保护专项资金和依法设立的森林生态效益补偿基金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "挪用、挤占，审计部门应定期进行审计监督"⟩⟩
theorem rule_0b15e21c1158_32 (a b : Evidence) :
    verified check_0b15e21c1158_32.first a (review check_0b15e21c1158_32 a b).1 ∧
    verified check_0b15e21c1158_32.second b (review check_0b15e21c1158_32 a b).2 :=
  verified_pair check_0b15e21c1158_32 a b
example : tests check_0b15e21c1158_32 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
