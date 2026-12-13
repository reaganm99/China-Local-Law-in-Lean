import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十八条（节选）　如有原则性分歧，应当举行全体会议讨论，必要时可以对有分歧意见的某些条款进行单独表决。
义务和选项分句分别核对
-/
def check_820c4fada633_28 : Rule :=
  ⟨⟨"如有原则性分歧，", .duty, "举行全体会议讨论"⟩, ⟨"必要时", .option, "对有分歧意见的某些条款进行单独表决"⟩⟩
theorem rule_820c4fada633_28 (a b : Evidence) :
    verified check_820c4fada633_28.first a (review check_820c4fada633_28 a b).1 ∧
    verified check_820c4fada633_28.second b (review check_820c4fada633_28 a b).2 :=
  verified_pair check_820c4fada633_28 a b
example : tests check_820c4fada633_28 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
