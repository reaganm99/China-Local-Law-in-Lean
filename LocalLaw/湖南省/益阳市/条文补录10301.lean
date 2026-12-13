import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三条（节选）　资江流域经济社会发展应当坚持生态优先、绿色发展，共抓大保护、不搞大开发；资江保护应当坚持科学规划、创新驱动、系统治理、联动协作、社会参与。
义务和义务分句分别核对
-/
def check_3903067399c5_3 : Rule :=
  ⟨⟨"资江流域经济社会发展", .duty, "坚持生态优先、绿色发展，共抓大保护、不搞大开发"⟩, ⟨"资江保护", .duty, "坚持科学规划、创新驱动、系统治理、联动协作、社会参与"⟩⟩
theorem rule_3903067399c5_3 (a b : Evidence) :
    verified check_3903067399c5_3.first a (review check_3903067399c5_3 a b).1 ∧
    verified check_3903067399c5_3.second b (review check_3903067399c5_3 a b).2 :=
  verified_pair check_3903067399c5_3 a b
example : tests check_3903067399c5_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
