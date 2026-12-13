import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第八条（节选）　地方立法应当遵循立法法确立的基本原则，从国家整体利益和全市人民的根本利益出发，科学合理地规定公民、法人、其他组织的权利、义务和国家机关的权力与责任；除规范机构编制的专项法规外，不得规定机构设置、人员编制等内容。
义务和禁令分句分别核对
-/
def check_a4984693d1e8_8 : Rule :=
  ⟨⟨"地方立法", .duty, "遵循立法法确立的基本原则，从国家整体利益和全市人民的根本利益出发，科学合理地规定公民、法人、其他组织的权利、义务和国家机关的权力与责任"⟩, ⟨"除规范机构编制的专项法规外，", .ban, "规定机构设置、人员编制等内容"⟩⟩
theorem rule_a4984693d1e8_8 (a b : Evidence) :
    verified check_a4984693d1e8_8.first a (review check_a4984693d1e8_8 a b).1 ∧
    verified check_a4984693d1e8_8.second b (review check_a4984693d1e8_8 a b).2 :=
  verified_pair check_a4984693d1e8_8 a b
example : tests check_a4984693d1e8_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
