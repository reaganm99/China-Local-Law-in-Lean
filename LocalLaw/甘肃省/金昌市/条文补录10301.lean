import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第二十六条（节选）　禁止携犬进入的区域，应当设置明显的禁入标志。
禁令和义务分句分别核对
-/
def check_2f4a81e183ee_26 : Rule :=
  ⟨⟨"", .ban, "携犬进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标志"⟩⟩
theorem rule_2f4a81e183ee_26 (a b : Evidence) :
    verified check_2f4a81e183ee_26.first a (review check_2f4a81e183ee_26 a b).1 ∧
    verified check_2f4a81e183ee_26.second b (review check_2f4a81e183ee_26 a b).2 :=
  verified_pair check_2f4a81e183ee_26 a b
example : tests check_2f4a81e183ee_26 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十六条（节选）　任何单位和个人应当爱护公共卫生环境，不得随地吐痰，乱扔废弃物，乱倒垃圾、污水、粪便等。
义务和禁令分句分别核对
-/
def check_70b5883bd33c_36 : Rule :=
  ⟨⟨"任何单位和个人", .duty, "爱护公共卫生环境"⟩, ⟨"", .ban, "随地吐痰，乱扔废弃物，乱倒垃圾、污水、粪便等"⟩⟩
theorem rule_70b5883bd33c_36 (a b : Evidence) :
    verified check_70b5883bd33c_36.first a (review check_70b5883bd33c_36 a b).1 ∧
    verified check_70b5883bd33c_36.second b (review check_70b5883bd33c_36 a b).2 :=
  verified_pair check_70b5883bd33c_36 a b
example : tests check_70b5883bd33c_36 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十九条（节选）　城市建设施工、拆除产生的建筑垃圾、渣土等废弃物，不得混入生活垃圾，应当单独堆放，按规定要求及时清运，投放在指定场所。
禁令和义务分句分别核对
-/
def check_70b5883bd33c_39 : Rule :=
  ⟨⟨"城市建设施工、拆除产生的建筑垃圾、渣土等废弃物，", .ban, "混入生活垃圾"⟩, ⟨"", .duty, "单独堆放，按规定要求及时清运，投放在指定场所"⟩⟩
theorem rule_70b5883bd33c_39 (a b : Evidence) :
    verified check_70b5883bd33c_39.first a (review check_70b5883bd33c_39 a b).1 ∧
    verified check_70b5883bd33c_39.second b (review check_70b5883bd33c_39 a b).2 :=
  verified_pair check_70b5883bd33c_39 a b
example : tests check_70b5883bd33c_39 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
