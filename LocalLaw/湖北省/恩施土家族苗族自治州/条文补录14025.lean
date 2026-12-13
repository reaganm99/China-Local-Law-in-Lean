import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十九条（节选）　酉水河通航水域航行的船舶应当配备污水、废油和垃圾等污染物、废弃物收集设施，禁止向水体排放、弃置船舶污染物和废弃物。
义务和禁令分句分别核对
-/
def check_7d43e321c21c_29 : Rule :=
  ⟨⟨"酉水河通航水域航行的船舶", .duty, "配备污水、废油和垃圾等污染物、废弃物收集设施"⟩, ⟨"", .ban, "向水体排放、弃置船舶污染物和废弃物"⟩⟩
theorem rule_7d43e321c21c_29 (a b : Evidence) :
    verified check_7d43e321c21c_29.first a (review check_7d43e321c21c_29 a b).1 ∧
    verified check_7d43e321c21c_29.second b (review check_7d43e321c21c_29 a b).2 :=
  verified_pair check_7d43e321c21c_29 a b
example : tests check_7d43e321c21c_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
