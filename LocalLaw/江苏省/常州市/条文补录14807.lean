import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十八条（节选）　家具、家用电器等体积较大或者需要分拆处理的大件垃圾应当投放至指定的收集点，或者预约收集单位收集，不得随意丢弃。
义务和禁令分句分别核对
-/
def check_677d81819e91_18 : Rule :=
  ⟨⟨"家具、家用电器等体积较大或者需要分拆处理的大件垃圾", .duty, "投放至指定的收集点，或者预约收集单位收集"⟩, ⟨"", .ban, "随意丢弃"⟩⟩
theorem rule_677d81819e91_18 (a b : Evidence) :
    verified check_677d81819e91_18.first a (review check_677d81819e91_18 a b).1 ∧
    verified check_677d81819e91_18.second b (review check_677d81819e91_18 a b).2 :=
  verified_pair check_677d81819e91_18 a b
example : tests check_677d81819e91_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
