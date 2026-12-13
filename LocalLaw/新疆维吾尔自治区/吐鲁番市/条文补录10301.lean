import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十条（节选）　主席团、专门委员会、各代表团全体会议审议议案和报告时，政府或者有关机关应当按要求派负责人员到会听取意见、回答询问，并可以对议案或者有关报告作补充说明。
义务和选项分句分别核对
-/
def check_e0cec71978f7_50 : Rule :=
  ⟨⟨"主席团、专门委员会、各代表团全体会议审议议案和报告时，政府或者有关机关", .duty, "按要求派负责人员到会听取意见、回答询问"⟩, ⟨"并", .option, "对议案或者有关报告作补充说明"⟩⟩
theorem rule_e0cec71978f7_50 (a b : Evidence) :
    verified check_e0cec71978f7_50.first a (review check_e0cec71978f7_50 a b).1 ∧
    verified check_e0cec71978f7_50.second b (review check_e0cec71978f7_50 a b).2 :=
  verified_pair check_e0cec71978f7_50 a b
example : tests check_e0cec71978f7_50 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行前将地方性法规草案发给代表，并可以适时组织代表研读讨论，征求代表的意见。
义务和选项分句分别核对
-/
def check_6a70113aa015_21 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", .duty, "在会议举行前将地方性法规草案发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表的意见"⟩⟩
theorem rule_6a70113aa015_21 (a b : Evidence) :
    verified check_6a70113aa015_21.first a (review check_6a70113aa015_21 a b).1 ∧
    verified check_6a70113aa015_21.second b (review check_6a70113aa015_21 a b).2 :=
  verified_pair check_6a70113aa015_21 a b
example : tests check_6a70113aa015_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
