import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十四条（节选）　生活垃圾应当分类收集、运输、处理，禁止将已分类的生活垃圾混合收集、运输、处理。
义务和禁令分句分别核对
-/
def check_27144837d422_24 : Rule :=
  ⟨⟨"生活垃圾", .duty, "分类收集、运输、处理"⟩, ⟨"", .ban, "将已分类的生活垃圾混合收集、运输、处理"⟩⟩
theorem rule_27144837d422_24 (a b : Evidence) :
    verified check_27144837d422_24.first a (review check_27144837d422_24 a b).1 ∧
    verified check_27144837d422_24.second b (review check_27144837d422_24 a b).2 :=
  verified_pair check_27144837d422_24 a b
example : tests check_27144837d422_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
