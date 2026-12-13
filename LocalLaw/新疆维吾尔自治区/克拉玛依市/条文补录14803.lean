import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第十一条（节选）　本市行政区域内可以饲养小型犬、中型犬和大型犬，禁止饲养烈性犬。
选项和禁令分句分别核对
-/
def check_04aa9fbc68e8_11 : Rule :=
  ⟨⟨"本市行政区域内", .option, "饲养小型犬、中型犬和大型犬"⟩, ⟨"", .ban, "饲养烈性犬"⟩⟩
theorem rule_04aa9fbc68e8_11 (a b : Evidence) :
    verified check_04aa9fbc68e8_11.first a (review check_04aa9fbc68e8_11 a b).1 ∧
    verified check_04aa9fbc68e8_11.second b (review check_04aa9fbc68e8_11 a b).2 :=
  verified_pair check_04aa9fbc68e8_11 a b
example : tests check_04aa9fbc68e8_11 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

end LocalLaw.Supplement
