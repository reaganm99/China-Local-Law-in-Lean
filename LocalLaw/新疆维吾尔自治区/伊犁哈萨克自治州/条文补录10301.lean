import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十条（节选）　自治州人民代表大会主席团、专门委员会会议或者代表团全体会议审议议案和有关报告时，州人民政府或者有关机关应当派负责人员到会，听取意见、回答询问，并可以对议案或者有关报告作补充说明。
义务和选项分句分别核对
-/
def check_e565cc57b887_50 : Rule :=
  ⟨⟨"自治州人民代表大会主席团、专门委员会会议或者代表团全体会议审议议案和有关报告时，州人民政府或者有关机关", .duty, "派负责人员到会，听取意见、回答询问"⟩, ⟨"并", .option, "对议案或者有关报告作补充说明"⟩⟩
theorem rule_e565cc57b887_50 (a b : Evidence) :
    verified check_e565cc57b887_50.first a (review check_e565cc57b887_50 a b).1 ∧
    verified check_e565cc57b887_50.second b (review check_e565cc57b887_50 a b).2 :=
  verified_pair check_e565cc57b887_50 a b
example : tests check_e565cc57b887_50 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
