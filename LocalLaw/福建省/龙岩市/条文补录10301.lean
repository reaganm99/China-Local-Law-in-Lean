import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十五条（节选）　城市道路、地下管线等市政基础设施工程施工除符合本条例第十二条规定外，还应当采取分段开挖、分段回填的方式施工；已回填的沟槽，应当采取覆盖或者洒水等防尘措施。
义务和义务分句分别核对
-/
def check_87d2ab12bcb9_15 : Rule :=
  ⟨⟨"城市道路、地下管线等市政基础设施工程施工除符合本条例第十二条规定外，还", .duty, "采取分段开挖、分段回填的方式施工"⟩, ⟨"已回填的沟槽，", .duty, "采取覆盖或者洒水等防尘措施"⟩⟩
theorem rule_87d2ab12bcb9_15 (a b : Evidence) :
    verified check_87d2ab12bcb9_15.first a (review check_87d2ab12bcb9_15 a b).1 ∧
    verified check_87d2ab12bcb9_15.second b (review check_87d2ab12bcb9_15 a b).2 :=
  verified_pair check_87d2ab12bcb9_15 a b
example : tests check_87d2ab12bcb9_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
