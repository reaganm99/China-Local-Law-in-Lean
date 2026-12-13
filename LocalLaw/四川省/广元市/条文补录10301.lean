import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十五条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室应当在会议举行前的一个月将地方性法规草案及其说明、必要的参阅资料，发给人大代表，并可以适时组织代表研读讨论，征求人大代表的意见。
义务和选项分句分别核对
-/
def check_b6c931c2d55c_25 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室", .duty, "在会议举行前的一个月将地方性法规草案及其说明、必要的参阅资料，发给人大代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求人大代表的意见"⟩⟩
theorem rule_b6c931c2d55c_25 (a b : Evidence) :
    verified check_b6c931c2d55c_25.first a (review check_b6c931c2d55c_25 a b).1 ∧
    verified check_b6c931c2d55c_25.second b (review check_b6c931c2d55c_25 a b).2 :=
  verified_pair check_b6c931c2d55c_25 a b
example : tests check_b6c931c2d55c_25 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
