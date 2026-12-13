import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十四条（节选）　住宿、商场、超市、餐饮及配送服务提供者不得主动向消费者提供一次性用品，并应当设置醒目提示标识，引导消费者减少使用或者不使用一次性用品。
禁令和义务分句分别核对
-/
def check_31c67b253720_24 : Rule :=
  ⟨⟨"住宿、商场、超市、餐饮及配送服务提供者", .ban, "主动向消费者提供一次性用品"⟩, ⟨"并", .duty, "设置醒目提示标识，引导消费者减少使用或者不使用一次性用品"⟩⟩
theorem rule_31c67b253720_24 (a b : Evidence) :
    verified check_31c67b253720_24.first a (review check_31c67b253720_24 a b).1 ∧
    verified check_31c67b253720_24.second b (review check_31c67b253720_24 a b).2 :=
  verified_pair check_31c67b253720_24 a b
example : tests check_31c67b253720_24 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
