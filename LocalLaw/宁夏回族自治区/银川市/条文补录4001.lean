import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第八条（节选）　对损害非公有制经济组织合法权益的行为，任何单位和个人有权举报。
单位及个人监督权核对
-/
def check_00995239f6f3_8 : Rule := ⟨.unit, "对损害非公有制经济组织合法权益的行为，任何单位和个人", "举报",
    .report, [], none⟩
theorem rule_00995239f6f3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_00995239f6f3_8 e h a = .listed ↔ covered check_00995239f6f3_8 e h a :=
  covered_iff check_00995239f6f3_8 e h a
example : tests check_00995239f6f3_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第八条（节选）　任何单位和个人对违反本条例规定的行为，有权投诉、举报。
单位及个人监督权核对
-/
def check_ed070bb04c60_8 : Rule := ⟨.unit, "任何单位和个人对违反本条例规定的行为，", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_ed070bb04c60_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ed070bb04c60_8 e h a = .listed ↔ covered check_ed070bb04c60_8 e h a :=
  covered_iff check_ed070bb04c60_8 e h a
example : tests check_ed070bb04c60_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十一条（节选）　任何单位和个人都有保护公园的义务，对违反本条例的行为有权劝阻、投诉、举报。
单位及个人监督权核对
-/
def check_136b1c01fea5_21 : Rule := ⟨.unit, "任何单位和个人都有保护公园的义务，对违反本条例的行为", "劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_136b1c01fea5_21 (e : Evidence) (h : Holder) (a : Act) :
    review check_136b1c01fea5_21 e h a = .listed ↔ covered check_136b1c01fea5_21 e h a :=
  covered_iff check_136b1c01fea5_21 e h a
example : tests check_136b1c01fea5_21 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十六条（节选）　任何单位和个人都有保护古树名木及其附属设施的义务，对损伤、破坏古树名木的行为，有权劝阻、检举和控告。
单位及个人监督权核对
-/
def check_43ae04c9d50b_16 : Rule := ⟨.unit, "任何单位和个人都有保护古树名木及其附属设施的义务，对损伤、破坏古树名木的行为，", "劝阻、检举和控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_43ae04c9d50b_16 (e : Evidence) (h : Holder) (a : Act) :
    review check_43ae04c9d50b_16 e h a = .listed ↔ covered check_43ae04c9d50b_16 e h a :=
  covered_iff check_43ae04c9d50b_16 e h a
example : tests check_43ae04c9d50b_16 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第八条（节选）　任何单位和个人都有保护声环境的义务，并有权对造成噪声污染的单位和个人进行投诉和举报。
单位及个人监督权核对
-/
def check_7ce56fcc2d7c_8 : Rule := ⟨.unit, "任何单位和个人都有保护声环境的义务，并", "对造成噪声污染的单位和个人进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_7ce56fcc2d7c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_7ce56fcc2d7c_8 e h a = .listed ↔ covered check_7ce56fcc2d7c_8 e h a :=
  covered_iff check_7ce56fcc2d7c_8 e h a
example : tests check_7ce56fcc2d7c_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第六条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例的行为有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_bf4c1a855f11_6 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例的行为", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_bf4c1a855f11_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_bf4c1a855f11_6 e h a = .listed ↔ covered check_bf4c1a855f11_6 e h a :=
  covered_iff check_bf4c1a855f11_6 e h a
example : tests check_bf4c1a855f11_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第十条（节选）　任何单位和个人都有依法保护西夏陵的责任和义务，有权制止、举报破坏西夏陵的行为。
单位及个人监督权核对
-/
def check_0214f6837fd9_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护西夏陵的责任和义务，", "制止、举报破坏西夏陵的行为",
    .stop, [.report], none⟩
theorem rule_0214f6837fd9_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_0214f6837fd9_10 e h a = .listed ↔ covered check_0214f6837fd9_10 e h a :=
  covered_iff check_0214f6837fd9_10 e h a
example : tests check_0214f6837fd9_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
