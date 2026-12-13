import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十一条（节选）　禁止携带犬只进入的区域，应当设置明显的禁入标志。
禁令和义务分句分别核对
-/
def check_30107d6f4044_31 : Rule :=
  ⟨⟨"", .ban, "携带犬只进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标志"⟩⟩
theorem rule_30107d6f4044_31 (a b : Evidence) :
    verified check_30107d6f4044_31.first a (review check_30107d6f4044_31 a b).1 ∧
    verified check_30107d6f4044_31.second b (review check_30107d6f4044_31 a b).2 :=
  verified_pair check_30107d6f4044_31 a b
example : tests check_30107d6f4044_31 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
