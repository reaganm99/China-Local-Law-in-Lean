import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十条（节选）　物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当按照约定继续处理物业服务事项，并有权请求支付相应的服务费用。
义务和权利分句分别核对
-/
def check_704841aea4cf_40 : Rule :=
  ⟨⟨"物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人", .duty, "按照约定继续处理物业服务事项"⟩, ⟨"并", .right, "请求支付相应的服务费用"⟩⟩
theorem rule_704841aea4cf_40 (a b : Evidence) :
    verified check_704841aea4cf_40.first a (review check_704841aea4cf_40 a b).1 ∧
    verified check_704841aea4cf_40.second b (review check_704841aea4cf_40 a b).2 :=
  verified_pair check_704841aea4cf_40 a b
example : tests check_704841aea4cf_40 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
