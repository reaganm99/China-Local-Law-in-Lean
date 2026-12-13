import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十五条（节选）　农村土地承包经营权纠纷当事人和解、调解不成或者不愿和解、调解的，可以向农村土地承包仲裁委员会申请仲裁，也可以直接向人民法院起诉。
选项和选项分句分别核对
-/
def check_4a84919ae7a7_25 : Rule :=
  ⟨⟨"农村土地承包经营权纠纷当事人和解、调解不成或者不愿和解、调解的，", .option, "向农村土地承包仲裁委员会申请仲裁"⟩, ⟨"也", .option, "直接向人民法院起诉"⟩⟩
theorem rule_4a84919ae7a7_25 (a b : Evidence) :
    verified check_4a84919ae7a7_25.first a (review check_4a84919ae7a7_25 a b).1 ∧
    verified check_4a84919ae7a7_25.second b (review check_4a84919ae7a7_25 a b).2 :=
  verified_pair check_4a84919ae7a7_25 a b
example : tests check_4a84919ae7a7_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
