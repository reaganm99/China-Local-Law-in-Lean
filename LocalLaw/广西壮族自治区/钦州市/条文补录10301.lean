import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第十七条（节选）　在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒，并按照规定路线运输；施工车辆轮胎不得带泥驶入城市道路，污染城市道路。
义务和禁令分句分别核对
-/
def check_b837ab368e97_17 : Rule :=
  ⟨⟨"在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", .duty, "采取密闭或者其他措施防止物料遗撒，并按照规定路线运输"⟩, ⟨"施工车辆轮胎", .ban, "带泥驶入城市道路，污染城市道路"⟩⟩
theorem rule_b837ab368e97_17 (a b : Evidence) :
    verified check_b837ab368e97_17.first a (review check_b837ab368e97_17 a b).1 ∧
    verified check_b837ab368e97_17.second b (review check_b837ab368e97_17 a b).2 :=
  verified_pair check_b837ab368e97_17 a b
example : tests check_b837ab368e97_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
