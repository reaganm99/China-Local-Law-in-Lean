import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第五十九条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以对报送备案的市人民政府制定的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_6debdb6cee23_59 : Rule :=
  ⟨⟨"市人民代表大会专门委员会、常务委员会工作机构", .option, "对报送备案的市人民政府制定的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_6debdb6cee23_59 (a b : Evidence) :
    verified check_6debdb6cee23_59.first a (review check_6debdb6cee23_59 a b).1 ∧
    verified check_6debdb6cee23_59.second b (review check_6debdb6cee23_59 a b).2 :=
  verified_pair check_6debdb6cee23_59 a b
example : tests check_6debdb6cee23_59 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十六条（节选）　禁止伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证，禁止使用其他车辆的电动自行车号牌、行驶证。
禁令和禁令分句分别核对
-/
def check_9c7c73fd3ca0_16 : Rule :=
  ⟨⟨"", .ban, "伪造、变造或者使用伪造、变造的电动自行车号牌、行驶证"⟩, ⟨"", .ban, "使用其他车辆的电动自行车号牌、行驶证"⟩⟩
theorem rule_9c7c73fd3ca0_16 (a b : Evidence) :
    verified check_9c7c73fd3ca0_16.first a (review check_9c7c73fd3ca0_16 a b).1 ∧
    verified check_9c7c73fd3ca0_16.second b (review check_9c7c73fd3ca0_16 a b).2 :=
  verified_pair check_9c7c73fd3ca0_16 a b
example : tests check_9c7c73fd3ca0_16 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
