import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议作出决定，并将决定情况向市人民代表大会下一次会议报告；也可以授权市人民代表大会常务委员会根据代表的意见进一步审议，提出修改方案，提请市人民代表大会下一次会议审议决定。
选项和选项分句分别核对
-/
def check_d46332588422_35 : Rule :=
  ⟨⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", .option, "授权市人民代表大会常务委员会根据代表的意见进一步审议作出决定，并将决定情况向市人民代表大会下一次会议报告"⟩, ⟨"也", .option, "授权市人民代表大会常务委员会根据代表的意见进一步审议，提出修改方案，提请市人民代表大会下一次会议审议决定"⟩⟩
theorem rule_d46332588422_35 (a b : Evidence) :
    verified check_d46332588422_35.first a (review check_d46332588422_35 a b).1 ∧
    verified check_d46332588422_35.second b (review check_d46332588422_35 a b).2 :=
  verified_pair check_d46332588422_35 a b
example : tests check_d46332588422_35 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四十二条（节选）　夫妻离婚后，男方不得以任何借口干预女方的正常生活和自由，不得侵犯女方的人身权利和财产权利。
禁令和禁令分句分别核对
-/
def check_a0e9d924ed5c_42 : Rule :=
  ⟨⟨"夫妻离婚后，男方", .ban, "以任何借口干预女方的正常生活和自由"⟩, ⟨"", .ban, "侵犯女方的人身权利和财产权利"⟩⟩
theorem rule_a0e9d924ed5c_42 (a b : Evidence) :
    verified check_a0e9d924ed5c_42.first a (review check_a0e9d924ed5c_42 a b).1 ∧
    verified check_a0e9d924ed5c_42.second b (review check_a0e9d924ed5c_42 a b).2 :=
  verified_pair check_a0e9d924ed5c_42 a b
example : tests check_a0e9d924ed5c_42 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十三条（节选）　市、旗县区人民政府城镇排水主管部门有权对排水情况实施监督检查，有关单位和个人不得拒绝或者阻挠。
权利和禁令分句分别核对
-/
def check_2adbdcce9b70_53 : Rule :=
  ⟨⟨"市、旗县区人民政府城镇排水主管部门", .right, "对排水情况实施监督检查"⟩, ⟨"有关单位和个人", .ban, "拒绝或者阻挠"⟩⟩
theorem rule_2adbdcce9b70_53 (a b : Evidence) :
    verified check_2adbdcce9b70_53.first a (review check_2adbdcce9b70_53 a b).1 ∧
    verified check_2adbdcce9b70_53.second b (review check_2adbdcce9b70_53 a b).2 :=
  verified_pair check_2adbdcce9b70_53 a b
example : tests check_2adbdcce9b70_53 =
    [.exercised, .prohibitedSeen, .exercised, .notSeen, .unexercised, .prohibitedSeen, .unexercised, .notSeen, .outside, .prohibitedSeen,
     .unexercised, .outside, .pending, .prohibitedSeen, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
