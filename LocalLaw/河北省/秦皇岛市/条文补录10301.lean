import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十一条（节选）　市、县（区）人民政府应当为零散务工人员待工指定场所，零散务工人员不得擅自占用城市道路以及其他公共场所招揽生意。
义务和禁令分句分别核对
-/
def check_8187ee855d7d_31 : Rule :=
  ⟨⟨"市、县（区）人民政府", .duty, "为零散务工人员待工指定场所"⟩, ⟨"零散务工人员", .ban, "擅自占用城市道路以及其他公共场所招揽生意"⟩⟩
theorem rule_8187ee855d7d_31 (a b : Evidence) :
    verified check_8187ee855d7d_31.first a (review check_8187ee855d7d_31 a b).1 ∧
    verified check_8187ee855d7d_31.second b (review check_8187ee855d7d_31 a b).2 :=
  verified_pair check_8187ee855d7d_31 a b
example : tests check_8187ee855d7d_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十三条（节选）　任何单位和个人禁止向雨水检查井、雨水管网以及其他海绵城市设施内排放污水或者倾倒垃圾、渣土、施工泥浆等废弃物；禁止擅自挖掘、拆改、侵占、损毁海绵城市设施以及其他危害海绵城市设施的行为。
禁令和禁令分句分别核对
-/
def check_0b9e448314bf_23 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "向雨水检查井、雨水管网以及其他海绵城市设施内排放污水或者倾倒垃圾、渣土、施工泥浆等废弃物"⟩, ⟨"", .ban, "擅自挖掘、拆改、侵占、损毁海绵城市设施以及其他危害海绵城市设施的行为"⟩⟩
theorem rule_0b9e448314bf_23 (a b : Evidence) :
    verified check_0b9e448314bf_23.first a (review check_0b9e448314bf_23 a b).1 ∧
    verified check_0b9e448314bf_23.second b (review check_0b9e448314bf_23 a b).2 :=
  verified_pair check_0b9e448314bf_23 a b
example : tests check_0b9e448314bf_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十三条（节选）　物业服务企业不得以业主拖欠物业服务费用、不配合管理为由，减少服务内容或者降低服务质量；不得通过中断供水、供电、供气、供热或者利用门禁、电梯控制系统限制业主出入等方式损害业主合法权益。
禁令和禁令分句分别核对
-/
def check_a896823fe225_33 : Rule :=
  ⟨⟨"物业服务企业", .ban, "以业主拖欠物业服务费用、不配合管理为由，减少服务内容或者降低服务质量"⟩, ⟨"", .ban, "通过中断供水、供电、供气、供热或者利用门禁、电梯控制系统限制业主出入等方式损害业主合法权益"⟩⟩
theorem rule_a896823fe225_33 (a b : Evidence) :
    verified check_a896823fe225_33.first a (review check_a896823fe225_33 a b).1 ∧
    verified check_a896823fe225_33.second b (review check_a896823fe225_33 a b).2 :=
  verified_pair check_a896823fe225_33 a b
example : tests check_a896823fe225_33 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
