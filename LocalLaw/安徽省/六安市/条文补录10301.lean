import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十五条（节选）　业主自用部位、自用设备的维修、养护，相邻业主、物业使用人应当给予配合，物业服务企业应当予以协助。
义务和义务分句分别核对
-/
def check_f884e4c798b8_45 : Rule :=
  ⟨⟨"业主自用部位、自用设备的维修、养护，相邻业主、物业使用人", .duty, "给予配合"⟩, ⟨"物业服务企业", .duty, "予以协助"⟩⟩
theorem rule_f884e4c798b8_45 (a b : Evidence) :
    verified check_f884e4c798b8_45.first a (review check_f884e4c798b8_45 a b).1 ∧
    verified check_f884e4c798b8_45.second b (review check_f884e4c798b8_45 a b).2 :=
  verified_pair check_f884e4c798b8_45 a b
example : tests check_f884e4c798b8_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
