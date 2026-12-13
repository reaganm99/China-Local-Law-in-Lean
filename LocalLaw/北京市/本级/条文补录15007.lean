import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十四条（节选）　恢复或者建设湿地应当考虑本地区水资源状况，充分利用雨洪水和再生水，禁止使用地下水。
义务和禁令分句分别核对
-/
def check_89753a224609_14 : Rule :=
  ⟨⟨"恢复或者建设湿地", .duty, "考虑本地区水资源状况，充分利用雨洪水和再生水"⟩, ⟨"", .ban, "使用地下水"⟩⟩
theorem rule_89753a224609_14 (a b : Evidence) :
    verified check_89753a224609_14.first a (review check_89753a224609_14 a b).1 ∧
    verified check_89753a224609_14.second b (review check_89753a224609_14 a b).2 :=
  verified_pair check_89753a224609_14 a b
example : tests check_89753a224609_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
