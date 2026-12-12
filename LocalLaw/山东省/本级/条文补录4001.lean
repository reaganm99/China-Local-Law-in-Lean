import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第六条（节选）　任何单位和个人都有权制止、检举和控告破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响公路安全的违法行为。
单位及个人监督权核对
-/
def check_c8ff79c0c7bf_6 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举和控告破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响公路安全的违法行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_c8ff79c0c7bf_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_c8ff79c0c7bf_6 e h a = .listed ↔ covered check_c8ff79c0c7bf_6 e h a :=
  covered_iff check_c8ff79c0c7bf_6 e h a
example : tests check_c8ff79c0c7bf_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第八条（节选）　任何单位和个人都有依法保护地震监测设施与地震观测环境的义务，对危害、破坏地震监测设施与地震观测环境的行为有权举报。
单位及个人监督权核对
-/
def check_ea48909bb21a_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护地震监测设施与地震观测环境的义务，对危害、破坏地震监测设施与地震观测环境的行为", "举报",
    .report, [], none⟩
theorem rule_ea48909bb21a_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ea48909bb21a_8 e h a = .listed ↔ covered check_ea48909bb21a_8 e h a :=
  covered_iff check_ea48909bb21a_8 e h a
example : tests check_ea48909bb21a_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第六条（节选）　任何单位和个人都有保护基本农田的义务，并有权检举、控告侵占、破坏基本农田的行为。
单位及个人监督权核对
-/
def check_8b9c7bb76098_6 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，并", "检举、控告侵占、破坏基本农田的行为",
    .denounce, [.accuse], none⟩
theorem rule_8b9c7bb76098_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8b9c7bb76098_6 e h a = .listed ↔ covered check_8b9c7bb76098_6 e h a :=
  covered_iff check_8b9c7bb76098_6 e h a
example : tests check_8b9c7bb76098_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四条（节选）　任何单位和个人都有权制止、检举歧视残疾人和侵害残疾人合法权益的行为。
单位及个人监督权核对
-/
def check_e6aa27b1e2a6_4 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举歧视残疾人和侵害残疾人合法权益的行为",
    .stop, [.denounce], none⟩
theorem rule_e6aa27b1e2a6_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_e6aa27b1e2a6_4 e h a = .listed ↔ covered check_e6aa27b1e2a6_4 e h a :=
  covered_iff check_e6aa27b1e2a6_4 e h a
example : tests check_e6aa27b1e2a6_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四条（节选）　任何单位和个人都有依法保护文物的义务，并有权对违反文物保护法律、法规的行为进行制止、投诉、举报。
单位及个人监督权核对
-/
def check_bf4fbe9dcf81_4 : Rule := ⟨.unit, "任何单位和个人都有依法保护文物的义务，并", "对违反文物保护法律、法规的行为进行制止、投诉、举报",
    .stop, [.complain, .report], none⟩
theorem rule_bf4fbe9dcf81_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_bf4fbe9dcf81_4 e h a = .listed ↔ covered check_bf4fbe9dcf81_4 e h a :=
  covered_iff check_bf4fbe9dcf81_4 e h a
example : tests check_bf4fbe9dcf81_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第六条（节选）　对违反无线电管理的行为，任何单位和个人有权向无线电管理机构投诉和举报。
单位及个人监督权核对
-/
def check_64bbfdf49564_6 : Rule := ⟨.unit, "对违反无线电管理的行为，任何单位和个人", "向无线电管理机构投诉和举报",
    .complain, [.report], some "无线电管理机构"⟩
theorem rule_64bbfdf49564_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_64bbfdf49564_6 e h a = .listed ↔ covered check_64bbfdf49564_6 e h a :=
  covered_iff check_64bbfdf49564_6 e h a
example : tests check_64bbfdf49564_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三条（节选）　任何单位和个人均有权检举、制止违反本条例的行为。
单位及个人监督权核对
-/
def check_ed99be269c28_3 : Rule := ⟨.unit, "任何单位和个人均", "检举、制止违反本条例的行为",
    .denounce, [.stop], none⟩
theorem rule_ed99be269c28_3 (e : Evidence) (h : Holder) (a : Act) :
    review check_ed99be269c28_3 e h a = .listed ↔ covered check_ed99be269c28_3 e h a :=
  covered_iff check_ed99be269c28_3 e h a
example : tests check_ed99be269c28_3 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第八条（节选）　任何组织和个人都有依法保护传承红色文化的义务，并有权对损毁、侵占、破坏、污损和歪曲、丑化、亵渎、否定红色文化的行为进行劝阻、举报。
组织及个人监督权核对
-/
def check_da4d6a09815e_8 : Rule := ⟨.organization, "任何组织和个人都有依法保护传承红色文化的义务，并", "对损毁、侵占、破坏、污损和歪曲、丑化、亵渎、否定红色文化的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_da4d6a09815e_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_da4d6a09815e_8 e h a = .listed ↔ covered check_da4d6a09815e_8 e h a :=
  covered_iff check_da4d6a09815e_8 e h a
example : tests check_da4d6a09815e_8 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第五条（节选）　对侵犯著作权以及与著作权有关权益的行为，任何单位和个人都有权检举和控告。
单位及个人监督权核对
-/
def check_db26ec271489_5 : Rule := ⟨.unit, "对侵犯著作权以及与著作权有关权益的行为，任何单位和个人都", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_db26ec271489_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_db26ec271489_5 e h a = .listed ↔ covered check_db26ec271489_5 e h a :=
  covered_iff check_db26ec271489_5 e h a
example : tests check_db26ec271489_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第七条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_9e65b85b63f3_7 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_9e65b85b63f3_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9e65b85b63f3_7 e h a = .listed ↔ covered check_9e65b85b63f3_7 e h a :=
  covered_iff check_9e65b85b63f3_7 e h a
example : tests check_9e65b85b63f3_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第八条（节选）　任何单位和个人都有保护黄河河道及其工程安全和参加黄河防汛抗洪的义务，都有责任保护黄河水质不受污染，并有权对破坏黄河河道及其附属设施和对水环境造成污染的行为进行制止、检举和控告。
单位及个人监督权核对
-/
def check_538932b88f87_8 : Rule := ⟨.unit, "任何单位和个人都有保护黄河河道及其工程安全和参加黄河防汛抗洪的义务，都有责任保护黄河水质不受污染，并", "对破坏黄河河道及其附属设施和对水环境造成污染的行为进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_538932b88f87_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_538932b88f87_8 e h a = .listed ↔ covered check_538932b88f87_8 e h a :=
  covered_iff check_538932b88f87_8 e h a
example : tests check_538932b88f87_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
