import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十四条（节选）　路边临时停车，应当在不影响交通的情况下，紧靠道路右侧，驾驶人员不得离车，上下人员或者装卸物品后立即驶离。
义务和禁令分句分别核对
-/
def check_cec91aac5cfd_14 : Rule :=
  ⟨⟨"路边临时停车，", .duty, "在不影响交通的情况下，紧靠道路右侧"⟩, ⟨"驾驶人员", .ban, "离车，上下人员或者装卸物品后立即驶离"⟩⟩
theorem rule_cec91aac5cfd_14 (a b : Evidence) :
    verified check_cec91aac5cfd_14.first a (review check_cec91aac5cfd_14 a b).1 ∧
    verified check_cec91aac5cfd_14.second b (review check_cec91aac5cfd_14 a b).2 :=
  verified_pair check_cec91aac5cfd_14 a b
example : tests check_cec91aac5cfd_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
