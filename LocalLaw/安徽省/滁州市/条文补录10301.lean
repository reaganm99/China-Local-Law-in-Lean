import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二十四条（节选）　风景名胜区内河溪、泉水、池潭的水流、水源，除按照风景名胜区规划要求整修利用外，应当保持原状，不得截流、改向或者作其他改变。
义务和禁令分句分别核对
-/
def check_a247c38206bb_24 : Rule :=
  ⟨⟨"风景名胜区内河溪、泉水、池潭的水流、水源，除按照风景名胜区规划要求整修利用外，", .duty, "保持原状"⟩, ⟨"", .ban, "截流、改向或者作其他改变"⟩⟩
theorem rule_a247c38206bb_24 (a b : Evidence) :
    verified check_a247c38206bb_24.first a (review check_a247c38206bb_24 a b).1 ∧
    verified check_a247c38206bb_24.second b (review check_a247c38206bb_24 a b).2 :=
  verified_pair check_a247c38206bb_24 a b
example : tests check_a247c38206bb_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
