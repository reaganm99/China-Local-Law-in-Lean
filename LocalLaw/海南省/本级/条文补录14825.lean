import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十二条（节选）　森林高火险期内，各级人民政府应当采取措施严格控制火源，严禁销售、燃放孔明灯。
义务和禁令分句分别核对
-/
def check_e9152350f818_22 : Rule :=
  ⟨⟨"森林高火险期内，各级人民政府", .duty, "采取措施严格控制火源"⟩, ⟨"", .ban, "销售、燃放孔明灯"⟩⟩
theorem rule_e9152350f818_22 (a b : Evidence) :
    verified check_e9152350f818_22.first a (review check_e9152350f818_22 a b).1 ∧
    verified check_e9152350f818_22.second b (review check_e9152350f818_22 a b).2 :=
  verified_pair check_e9152350f818_22 a b
example : tests check_e9152350f818_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
