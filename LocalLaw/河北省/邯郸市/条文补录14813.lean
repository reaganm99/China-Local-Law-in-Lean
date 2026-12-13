import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十条（节选）　机动车、非机动车应当在划定的地点停放，排列整齐，不得影响市容和通行。
义务和禁令分句分别核对
-/
def check_2b7615f24642_30 : Rule :=
  ⟨⟨"机动车、非机动车", .duty, "在划定的地点停放，排列整齐"⟩, ⟨"", .ban, "影响市容和通行"⟩⟩
theorem rule_2b7615f24642_30 (a b : Evidence) :
    verified check_2b7615f24642_30.first a (review check_2b7615f24642_30 a b).1 ∧
    verified check_2b7615f24642_30.second b (review check_2b7615f24642_30 a b).2 :=
  verified_pair check_2b7615f24642_30 a b
example : tests check_2b7615f24642_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
