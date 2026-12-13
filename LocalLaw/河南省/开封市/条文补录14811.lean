import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十七条（节选）　属于国家所有的纪念建筑物、古建筑，可以建立博物馆、纪念馆，或者辟为参观游览场所，不得擅自改变其用途。
选项和禁令分句分别核对
-/
def check_fa2ed1f8c149_17 : Rule :=
  ⟨⟨"属于国家所有的纪念建筑物、古建筑，", .option, "建立博物馆、纪念馆，或者辟为参观游览场所"⟩, ⟨"", .ban, "擅自改变其用途"⟩⟩
theorem rule_fa2ed1f8c149_17 (a b : Evidence) :
    verified check_fa2ed1f8c149_17.first a (review check_fa2ed1f8c149_17 a b).1 ∧
    verified check_fa2ed1f8c149_17.second b (review check_fa2ed1f8c149_17 a b).2 :=
  verified_pair check_fa2ed1f8c149_17 a b
example : tests check_fa2ed1f8c149_17 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

end LocalLaw.Supplement
