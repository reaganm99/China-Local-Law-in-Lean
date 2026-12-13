import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十一条（节选）　物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付该期间的物业费。
义务和选项分句分别核对
-/
def check_e39cb1f0f207_61 : Rule :=
  ⟨⟨"物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人", .duty, "继续处理物业服务事项"⟩, ⟨"并", .option, "请求业主支付该期间的物业费"⟩⟩
theorem rule_e39cb1f0f207_61 (a b : Evidence) :
    verified check_e39cb1f0f207_61.first a (review check_e39cb1f0f207_61 a b).1 ∧
    verified check_e39cb1f0f207_61.second b (review check_e39cb1f0f207_61 a b).2 :=
  verified_pair check_e39cb1f0f207_61 a b
example : tests check_e39cb1f0f207_61 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
