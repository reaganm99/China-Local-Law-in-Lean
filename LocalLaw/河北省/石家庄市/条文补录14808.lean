import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十四条（节选）　人大常委会会议审议撤销规范性文件或者其部分内容的议案时，制定机关应当派人到会听取意见，回答询问，并可以书面提出陈述意见。
义务和选项分句分别核对
-/
def check_70986d3f0121_14 : Rule :=
  ⟨⟨"人大常委会会议审议撤销规范性文件或者其部分内容的议案时，制定机关", .duty, "派人到会听取意见，回答询问"⟩, ⟨"并", .option, "书面提出陈述意见"⟩⟩
theorem rule_70986d3f0121_14 (a b : Evidence) :
    verified check_70986d3f0121_14.first a (review check_70986d3f0121_14 a b).1 ∧
    verified check_70986d3f0121_14.second b (review check_70986d3f0121_14 a b).2 :=
  verified_pair check_70986d3f0121_14 a b
example : tests check_70986d3f0121_14 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
