import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第九条（节选）　任何单位和个人都应当爱护公园景观和设施，并有权对破坏公园环境的行为进行劝阻和举报。
义务和权利分句分别核对
-/
def check_d3134a3c0314_9 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "爱护公园景观和设施"⟩, ⟨"并", .right, "对破坏公园环境的行为进行劝阻和举报"⟩⟩
theorem rule_d3134a3c0314_9 (a b : Evidence) :
    verified check_d3134a3c0314_9.first a (review check_d3134a3c0314_9 a b).1 ∧
    verified check_d3134a3c0314_9.second b (review check_d3134a3c0314_9 a b).2 :=
  verified_pair check_d3134a3c0314_9 a b
example : tests check_d3134a3c0314_9 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
