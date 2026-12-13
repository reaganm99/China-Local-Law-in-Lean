import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二十条（节选）　公众在使用公共文化设施时，应当遵守公共秩序，爱护公共设施，不得损坏公共设施设备和物品。
义务和禁令分句分别核对
-/
def check_099eb5788a1e_20 : Rule :=
  ⟨⟨"公众在使用公共文化设施时，", .duty, "遵守公共秩序，爱护公共设施"⟩, ⟨"", .ban, "损坏公共设施设备和物品"⟩⟩
theorem rule_099eb5788a1e_20 (a b : Evidence) :
    verified check_099eb5788a1e_20.first a (review check_099eb5788a1e_20 a b).1 ∧
    verified check_099eb5788a1e_20.second b (review check_099eb5788a1e_20 a b).2 :=
  verified_pair check_099eb5788a1e_20 a b
example : tests check_099eb5788a1e_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
