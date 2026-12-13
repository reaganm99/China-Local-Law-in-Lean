import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十九条（节选）　物业服务人依法代收代支相关费用，应当制作账目并公开，业主可以进行查询。
义务和选项分句分别核对
-/
def check_445492ab2ce7_29 : Rule :=
  ⟨⟨"物业服务人依法代收代支相关费用，", .duty, "制作账目并公开"⟩, ⟨"业主", .option, "进行查询"⟩⟩
theorem rule_445492ab2ce7_29 (a b : Evidence) :
    verified check_445492ab2ce7_29.first a (review check_445492ab2ce7_29 a b).1 ∧
    verified check_445492ab2ce7_29.second b (review check_445492ab2ce7_29 a b).2 :=
  verified_pair check_445492ab2ce7_29 a b
example : tests check_445492ab2ce7_29 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
