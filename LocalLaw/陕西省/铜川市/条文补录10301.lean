import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十九条（节选）　禁止非管理人员操作河道上的涵闸闸门，禁止任何组织和个人干扰河道管理单位的正常工作。
禁令和禁令分句分别核对
-/
def check_a8855950f0cf_19 : Rule :=
  ⟨⟨"", .ban, "非管理人员操作河道上的涵闸闸门"⟩, ⟨"", .ban, "任何组织和个人干扰河道管理单位的正常工作"⟩⟩
theorem rule_a8855950f0cf_19 (a b : Evidence) :
    verified check_a8855950f0cf_19.first a (review check_a8855950f0cf_19 a b).1 ∧
    verified check_a8855950f0cf_19.second b (review check_a8855950f0cf_19 a b).2 :=
  verified_pair check_a8855950f0cf_19 a b
example : tests check_a8855950f0cf_19 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
