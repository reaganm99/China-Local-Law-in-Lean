import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十七条（节选）　常务委员会应当适时对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多部法规一并提出法规修改或者废止案。
义务和选项分句分别核对
-/
def check_2653133ec44d_47 : Rule :=
  ⟨⟨"常务委员会", .duty, "适时对现行有效的地方性法规进行清理"⟩, ⟨"", .option, "采用集中修改或者废止的方式，对多部法规一并提出法规修改或者废止案"⟩⟩
theorem rule_2653133ec44d_47 (a b : Evidence) :
    verified check_2653133ec44d_47.first a (review check_2653133ec44d_47 a b).1 ∧
    verified check_2653133ec44d_47.second b (review check_2653133ec44d_47 a b).2 :=
  verified_pair check_2653133ec44d_47 a b
example : tests check_2653133ec44d_47 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
