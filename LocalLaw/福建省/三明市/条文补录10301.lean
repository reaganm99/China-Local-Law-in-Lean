import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十八条（节选）　万寿岩国家考古遗址公园的建设，应当有利于遗址保护、展示与利用，应当注重保护、收藏、科研、参观、宣传、教育等功能的发挥。
义务和义务分句分别核对
-/
def check_c289e5bf08d1_18 : Rule :=
  ⟨⟨"万寿岩国家考古遗址公园的建设，", .duty, "有利于遗址保护、展示与利用"⟩, ⟨"", .duty, "注重保护、收藏、科研、参观、宣传、教育等功能的发挥"⟩⟩
theorem rule_c289e5bf08d1_18 (a b : Evidence) :
    verified check_c289e5bf08d1_18.first a (review check_c289e5bf08d1_18 a b).1 ∧
    verified check_c289e5bf08d1_18.second b (review check_c289e5bf08d1_18 a b).2 :=
  verified_pair check_c289e5bf08d1_18 a b
example : tests check_c289e5bf08d1_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
