import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十条（节选）　禁止犬只进入的场所，应当设置明显的禁入标识。
禁令和义务分句分别核对
-/
def check_19c6fb9332c4_20 : Rule :=
  ⟨⟨"", .ban, "犬只进入的场所"⟩, ⟨"", .duty, "设置明显的禁入标识"⟩⟩
theorem rule_19c6fb9332c4_20 (a b : Evidence) :
    verified check_19c6fb9332c4_20.first a (review check_19c6fb9332c4_20 a b).1 ∧
    verified check_19c6fb9332c4_20.second b (review check_19c6fb9332c4_20 a b).2 :=
  verified_pair check_19c6fb9332c4_20 a b
example : tests check_19c6fb9332c4_20 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
