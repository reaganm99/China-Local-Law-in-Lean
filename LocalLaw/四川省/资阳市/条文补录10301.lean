import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十七条（节选）　城市机动车清洗场（站）不得占道作业，不得任意排放洗车污水。
禁令和禁令分句分别核对
-/
def check_c5a06f06bd49_37 : Rule :=
  ⟨⟨"城市机动车清洗场（站）", .ban, "占道作业"⟩, ⟨"", .ban, "任意排放洗车污水"⟩⟩
theorem rule_c5a06f06bd49_37 (a b : Evidence) :
    verified check_c5a06f06bd49_37.first a (review check_c5a06f06bd49_37 a b).1 ∧
    verified check_c5a06f06bd49_37.second b (review check_c5a06f06bd49_37 a b).2 :=
  verified_pair check_c5a06f06bd49_37 a b
example : tests check_c5a06f06bd49_37 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十六条（节选）　村级河湖长对上级河湖长制责任单位履行河湖管理、保护、治理职责的情况，有权进行询问，并且可以将其了解的情况和群众的意见向上级河湖长或者河长制办公室反映。
权利和选项分句分别核对
-/
def check_5ac08cec1af6_16 : Rule :=
  ⟨⟨"村级河湖长对上级河湖长制责任单位履行河湖管理、保护、治理职责的情况，", .right, "进行询问"⟩, ⟨"并且", .option, "将其了解的情况和群众的意见向上级河湖长或者河长制办公室反映"⟩⟩
theorem rule_5ac08cec1af6_16 (a b : Evidence) :
    verified check_5ac08cec1af6_16.first a (review check_5ac08cec1af6_16 a b).1 ∧
    verified check_5ac08cec1af6_16.second b (review check_5ac08cec1af6_16 a b).2 :=
  verified_pair check_5ac08cec1af6_16 a b
example : tests check_5ac08cec1af6_16 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
