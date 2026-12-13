import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十二条（节选）　宗教活动场所应当倡导安全燃香和文明敬香，使用的燃香类产品，应当符合国家标准。
义务和义务分句分别核对
-/
def check_e4e4c62831a2_22 : Rule :=
  ⟨⟨"宗教活动场所", .duty, "倡导安全燃香和文明敬香，使用的燃香类产品"⟩, ⟨"", .duty, "符合国家标准"⟩⟩
theorem rule_e4e4c62831a2_22 (a b : Evidence) :
    verified check_e4e4c62831a2_22.first a (review check_e4e4c62831a2_22 a b).1 ∧
    verified check_e4e4c62831a2_22.second b (review check_e4e4c62831a2_22 a b).2 :=
  verified_pair check_e4e4c62831a2_22 a b
example : tests check_e4e4c62831a2_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
