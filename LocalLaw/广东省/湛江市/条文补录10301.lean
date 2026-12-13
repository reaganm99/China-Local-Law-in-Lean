import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十一条（节选）　驾驶人临时停放车辆，应当按照指定的区域和停放类型停放，禁止乱停乱放。
义务和禁令分句分别核对
-/
def check_da9342de2aa1_21 : Rule :=
  ⟨⟨"驾驶人临时停放车辆，", .duty, "按照指定的区域和停放类型停放"⟩, ⟨"", .ban, "乱停乱放"⟩⟩
theorem rule_da9342de2aa1_21 (a b : Evidence) :
    verified check_da9342de2aa1_21.first a (review check_da9342de2aa1_21 a b).1 ∧
    verified check_da9342de2aa1_21.second b (review check_da9342de2aa1_21 a b).2 :=
  verified_pair check_da9342de2aa1_21 a b
example : tests check_da9342de2aa1_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
