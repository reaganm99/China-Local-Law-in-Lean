import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十八条（节选）　规划要求新建地下工程与周边地下工程相连通的，建设单位应当按照规划要求连通，相关权利人应当提供必要的便利。
义务和义务分句分别核对
-/
def check_d85671a16a8c_28 : Rule :=
  ⟨⟨"规划要求新建地下工程与周边地下工程相连通的，建设单位", .duty, "按照规划要求连通"⟩, ⟨"相关权利人", .duty, "提供必要的便利"⟩⟩
theorem rule_d85671a16a8c_28 (a b : Evidence) :
    verified check_d85671a16a8c_28.first a (review check_d85671a16a8c_28 a b).1 ∧
    verified check_d85671a16a8c_28.second b (review check_d85671a16a8c_28 a b).2 :=
  verified_pair check_d85671a16a8c_28 a b
example : tests check_d85671a16a8c_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
