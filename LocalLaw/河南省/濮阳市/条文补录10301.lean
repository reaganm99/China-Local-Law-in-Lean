import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十五条（节选）　城乡公共供水管网覆盖的区域，禁止擅自新建、改建、扩建自备水井；已有的自备水井，市、县、区人民政府应当制定处置计划，并组织实施。
禁令和义务分句分别核对
-/
def check_076c07539ec0_15 : Rule :=
  ⟨⟨"城乡公共供水管网覆盖的区域，", .ban, "擅自新建、改建、扩建自备水井"⟩, ⟨"已有的自备水井，市、县、区人民政府", .duty, "制定处置计划，并组织实施"⟩⟩
theorem rule_076c07539ec0_15 (a b : Evidence) :
    verified check_076c07539ec0_15.first a (review check_076c07539ec0_15 a b).1 ∧
    verified check_076c07539ec0_15.second b (review check_076c07539ec0_15 a b).2 :=
  verified_pair check_076c07539ec0_15 a b
example : tests check_076c07539ec0_15 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
