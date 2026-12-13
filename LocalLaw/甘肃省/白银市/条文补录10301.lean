import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十三条（节选）　公共场所禁止吸烟，人群密集的服务机构应当在室外划定固定吸烟区。
禁令和义务分句分别核对
-/
def check_e01d2490cd33_23 : Rule :=
  ⟨⟨"公共场所", .ban, "吸烟"⟩, ⟨"人群密集的服务机构", .duty, "在室外划定固定吸烟区"⟩⟩
theorem rule_e01d2490cd33_23 (a b : Evidence) :
    verified check_e01d2490cd33_23.first a (review check_e01d2490cd33_23 a b).1 ∧
    verified check_e01d2490cd33_23.second b (review check_e01d2490cd33_23 a b).2 :=
  verified_pair check_e01d2490cd33_23 a b
example : tests check_e01d2490cd33_23 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
