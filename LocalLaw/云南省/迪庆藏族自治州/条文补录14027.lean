import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十二条（节选）　禁止在城市主要街道两侧及重要场所附近设置废旧物品回收场所，不得沿街堆放废旧回收物品。
禁令和禁令分句分别核对
-/
def check_1d9ccb0f1607_22 : Rule :=
  ⟨⟨"", .ban, "在城市主要街道两侧及重要场所附近设置废旧物品回收场所"⟩, ⟨"", .ban, "沿街堆放废旧回收物品"⟩⟩
theorem rule_1d9ccb0f1607_22 (a b : Evidence) :
    verified check_1d9ccb0f1607_22.first a (review check_1d9ccb0f1607_22 a b).1 ∧
    verified check_1d9ccb0f1607_22.second b (review check_1d9ccb0f1607_22 a b).2 :=
  verified_pair check_1d9ccb0f1607_22 a b
example : tests check_1d9ccb0f1607_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
