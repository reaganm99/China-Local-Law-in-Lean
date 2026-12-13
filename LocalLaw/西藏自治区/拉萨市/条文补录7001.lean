import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十三条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_ebd26707a46a_53 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_ebd26707a46a_53 (e : Evidence) :
    (review check_ebd26707a46a_53 e = .missing ∨ review check_ebd26707a46a_53 e = .prohibited) ↔
    conflict check_ebd26707a46a_53 e := conflict_iff check_ebd26707a46a_53 e
example : tests check_ebd26707a46a_53 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十一条（节选）　列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议已满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议议程审议的，市人民代表大会常务委员会主任会议可以决定终止审议，并向市人民代表大会常务委员会报告；
条件与规范方向核对
-/
def check_44fe35306cd6_51 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议已满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议议程审议", .condition, "市人民代表大会常务委员会主任会议", .option, "决定终止审议，并向市人民代表大会常务委员会报告"⟩
theorem rule_44fe35306cd6_51 (e : Evidence) :
    (review check_44fe35306cd6_51 e = .missing ∨ review check_44fe35306cd6_51 e = .prohibited) ↔
    conflict check_44fe35306cd6_51 e := conflict_iff check_44fe35306cd6_51 e
example : tests check_44fe35306cd6_51 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十条（节选）　违反本条例第十九条第二款规定的，不按设计施工的或不能按期竣工，影响蓄水、供水、排水和行洪的，水行政主管部门可以责令建设单位停止施工或者采取其他保护措施。
条件与规范方向核对
-/
def check_f6f1d07f3e52_30 : Rule :=
  ⟨"违反本条例第十九条第二款规定的，不按设计施工的或不能按期竣工，影响蓄水、供水、排水和行洪", .condition, "水行政主管部门", .option, "责令建设单位停止施工或者采取其他保护措施"⟩
theorem rule_f6f1d07f3e52_30 (e : Evidence) :
    (review check_f6f1d07f3e52_30 e = .missing ∨ review check_f6f1d07f3e52_30 e = .prohibited) ↔
    conflict check_f6f1d07f3e52_30 e := conflict_iff check_f6f1d07f3e52_30 e
example : tests check_f6f1d07f3e52_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十九条（节选）　因物业维修需要，相关单位进入物业服务区域内提供服务的，业主、物业服务人应当配合。
条件与规范方向核对
-/
def check_6ce3c5d2fad8_69 : Rule :=
  ⟨"因物业维修需要，相关单位进入物业服务区域内提供服务", .condition, "业主、物业服务人", .duty, "配合"⟩
theorem rule_6ce3c5d2fad8_69 (e : Evidence) :
    (review check_6ce3c5d2fad8_69 e = .missing ∨ review check_6ce3c5d2fad8_69 e = .prohibited) ↔
    conflict check_6ce3c5d2fad8_69 e := conflict_iff check_6ce3c5d2fad8_69 e
example : tests check_6ce3c5d2fad8_69 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
