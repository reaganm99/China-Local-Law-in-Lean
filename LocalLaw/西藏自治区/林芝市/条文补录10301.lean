import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十七条（节选）　禁止以歪曲、贬损、丑化等方式利用红色文化资源，禁止歪曲、丑化、亵渎、否定英雄烈士事迹和精神。
禁令和禁令分句分别核对
-/
def check_baf2b0814e43_27 : Rule :=
  ⟨⟨"", .ban, "以歪曲、贬损、丑化等方式利用红色文化资源"⟩, ⟨"", .ban, "歪曲、丑化、亵渎、否定英雄烈士事迹和精神"⟩⟩
theorem rule_baf2b0814e43_27 (a b : Evidence) :
    verified check_baf2b0814e43_27.first a (review check_baf2b0814e43_27 a b).1 ∧
    verified check_baf2b0814e43_27.second b (review check_baf2b0814e43_27 a b).2 :=
  verified_pair check_baf2b0814e43_27 a b
example : tests check_baf2b0814e43_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
