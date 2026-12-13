import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十七条（节选）　洮河流域乡（镇）人民政府应当加强对未进入河道管理名录的河流（河沟）的管理，洮河流域县（市）人民政府可以制定相关管理办法。
义务和选项分句分别核对
-/
def check_276f5d20afaa_17 : Rule :=
  ⟨⟨"洮河流域乡（镇）人民政府", .duty, "加强对未进入河道管理名录的河流（河沟）的管理"⟩, ⟨"洮河流域县（市）人民政府", .option, "制定相关管理办法"⟩⟩
theorem rule_276f5d20afaa_17 (a b : Evidence) :
    verified check_276f5d20afaa_17.first a (review check_276f5d20afaa_17 a b).1 ∧
    verified check_276f5d20afaa_17.second b (review check_276f5d20afaa_17 a b).2 :=
  verified_pair check_276f5d20afaa_17 a b
example : tests check_276f5d20afaa_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
