import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十六条（节选）　物业服务企业解除前期物业服务合同的，应当提前30日告知开发建设单位，开发建设单位必须选聘新的物业服务企业，进行物业服务。
义务和义务分句分别核对
-/
def check_eb7a7c354e0f_46 : Rule :=
  ⟨⟨"物业服务企业解除前期物业服务合同的，", .duty, "提前30日告知开发建设单位"⟩, ⟨"开发建设单位", .duty, "选聘新的物业服务企业，进行物业服务"⟩⟩
theorem rule_eb7a7c354e0f_46 (a b : Evidence) :
    verified check_eb7a7c354e0f_46.first a (review check_eb7a7c354e0f_46 a b).1 ∧
    verified check_eb7a7c354e0f_46.second b (review check_eb7a7c354e0f_46 a b).2 :=
  verified_pair check_eb7a7c354e0f_46 a b
example : tests check_eb7a7c354e0f_46 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
