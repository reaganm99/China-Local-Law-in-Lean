import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十五条（节选）　任何单位和个人都可以对餐饮浪费行为进行善意提醒、劝阻，并有权向12345政务服务便民热线或者有关部门投诉举报。
选项和权利分句分别核对
-/
def check_7762918f51a3_15 : Rule :=
  ⟨⟨"任何单位和个人都", .option, "对餐饮浪费行为进行善意提醒、劝阻"⟩, ⟨"并", .right, "向12345政务服务便民热线或者有关部门投诉举报"⟩⟩
theorem rule_7762918f51a3_15 (a b : Evidence) :
    verified check_7762918f51a3_15.first a (review check_7762918f51a3_15 a b).1 ∧
    verified check_7762918f51a3_15.second b (review check_7762918f51a3_15 a b).2 :=
  verified_pair check_7762918f51a3_15 a b
example : tests check_7762918f51a3_15 =
    [.chosen, .exercised, .chosen, .unexercised, .unused, .exercised, .unused, .unexercised, .outside, .exercised,
     .unused, .outside, .pending, .exercised, .unused, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第八条（节选）　任何单位和个人都有享受良好城市绿化的权利，履行爱护城市绿化和绿化设施的义务，有权对破坏城市绿化和绿化设施的行为进行劝阻，并可以向城市绿化行政主管部门投诉、举报。
权利和选项分句分别核对
-/
def check_fc2b1d646032_8 : Rule :=
  ⟨⟨"任何单位和个人都有享受良好城市绿化的权利，履行爱护城市绿化和绿化设施的义务，", .right, "对破坏城市绿化和绿化设施的行为进行劝阻"⟩, ⟨"并", .option, "向城市绿化行政主管部门投诉、举报"⟩⟩
theorem rule_fc2b1d646032_8 (a b : Evidence) :
    verified check_fc2b1d646032_8.first a (review check_fc2b1d646032_8 a b).1 ∧
    verified check_fc2b1d646032_8.second b (review check_fc2b1d646032_8 a b).2 :=
  verified_pair check_fc2b1d646032_8 a b
example : tests check_fc2b1d646032_8 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
