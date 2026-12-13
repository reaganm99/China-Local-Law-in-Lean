import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十一条（节选）　禁止正三轮摩托车、畜力车在市区道路上行驶；除驾驭人外畜力车在其他道路上行驶时不得载人。
禁令和禁令分句分别核对
-/
def check_c8b59d605363_31 : Rule :=
  ⟨⟨"", .ban, "正三轮摩托车、畜力车在市区道路上行驶"⟩, ⟨"除驾驭人外畜力车在其他道路上行驶时", .ban, "载人"⟩⟩
theorem rule_c8b59d605363_31 (a b : Evidence) :
    verified check_c8b59d605363_31.first a (review check_c8b59d605363_31 a b).1 ∧
    verified check_c8b59d605363_31.second b (review check_c8b59d605363_31 a b).2 :=
  verified_pair check_c8b59d605363_31 a b
example : tests check_c8b59d605363_31 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
