import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十一条（节选）　学校应当设置停车区或者停车泊位；新建学校应当配建停车设施，规划停车区或者停车泊位，确保接送学生安全和交通畅通。
义务和义务分句分别核对
-/
def check_c558358b5288_61 : Rule :=
  ⟨⟨"学校", .duty, "设置停车区或者停车泊位"⟩, ⟨"新建学校", .duty, "配建停车设施，规划停车区或者停车泊位，确保接送学生安全和交通畅通"⟩⟩
theorem rule_c558358b5288_61 (a b : Evidence) :
    verified check_c558358b5288_61.first a (review check_c558358b5288_61 a b).1 ∧
    verified check_c558358b5288_61.second b (review check_c558358b5288_61 a b).2 :=
  verified_pair check_c558358b5288_61 a b
example : tests check_c558358b5288_61 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
