import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十八条（节选）　常务委员会审议法规案时，应当邀请有关的市人民代表大会代表列席会议，可以邀请基层立法联系点负责人、公民列席或者旁听会议。
义务和选项分句分别核对
-/
def check_7e25c278474b_38 : Rule :=
  ⟨⟨"常务委员会审议法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩, ⟨"", .option, "邀请基层立法联系点负责人、公民列席或者旁听会议"⟩⟩
theorem rule_7e25c278474b_38 (a b : Evidence) :
    verified check_7e25c278474b_38.first a (review check_7e25c278474b_38 a b).1 ∧
    verified check_7e25c278474b_38.second b (review check_7e25c278474b_38 a b).2 :=
  verified_pair check_7e25c278474b_38 a b
example : tests check_7e25c278474b_38 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
