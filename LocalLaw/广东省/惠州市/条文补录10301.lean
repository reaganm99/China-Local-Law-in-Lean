import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十五条（节选）　历史文化街区保护规划的编制除了应当符合国家和省的有关规定之外，还应当明确历史文化街区的功能定位、合理利用发展指引。
义务和义务分句分别核对
-/
def check_635bac02ae35_15 : Rule :=
  ⟨⟨"历史文化街区保护规划的编制除了", .duty, "符合国家和省的有关规定之外"⟩, ⟨"还", .duty, "明确历史文化街区的功能定位、合理利用发展指引"⟩⟩
theorem rule_635bac02ae35_15 (a b : Evidence) :
    verified check_635bac02ae35_15.first a (review check_635bac02ae35_15 a b).1 ∧
    verified check_635bac02ae35_15.second b (review check_635bac02ae35_15 a b).2 :=
  verified_pair check_635bac02ae35_15 a b
example : tests check_635bac02ae35_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
