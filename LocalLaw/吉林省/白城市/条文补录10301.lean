import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十四条（节选）　旅游区管理机构应当根据旅游区最大承载量，制定和实施游客流量控制方案，并可以采取门票预约等方式，对旅游区接待游客的数量进行控制，保障旅游活动安全有序。
义务和选项分句分别核对
-/
def check_84e558ed9ea2_14 : Rule :=
  ⟨⟨"旅游区管理机构", .duty, "根据旅游区最大承载量，制定和实施游客流量控制方案"⟩, ⟨"并", .option, "采取门票预约等方式，对旅游区接待游客的数量进行控制，保障旅游活动安全有序"⟩⟩
theorem rule_84e558ed9ea2_14 (a b : Evidence) :
    verified check_84e558ed9ea2_14.first a (review check_84e558ed9ea2_14 a b).1 ∧
    verified check_84e558ed9ea2_14.second b (review check_84e558ed9ea2_14 a b).2 :=
  verified_pair check_84e558ed9ea2_14 a b
example : tests check_84e558ed9ea2_14 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
