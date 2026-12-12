import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第五条（节选）　任何单位和个人都有保护水利工程设施安全的义务，并有权制止、检举和控告破坏水利工程设施的行为。
单位及个人监督权核对
-/
def check_5c1e708df34f_5 : Rule := ⟨.unit, "任何单位和个人都有保护水利工程设施安全的义务，并", "制止、检举和控告破坏水利工程设施的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_5c1e708df34f_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_5c1e708df34f_5 e h a = .listed ↔ covered check_5c1e708df34f_5 e h a :=
  covered_iff check_5c1e708df34f_5 e h a
example : tests check_5c1e708df34f_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第五条（节选）　任何单位和个人都有保护水网工程和水环境的义务，对破坏水网工程和损害水环境的行为有权进行检举和控告。
单位及个人监督权核对
-/
def check_f6018a5a9fe2_5 : Rule := ⟨.unit, "任何单位和个人都有保护水网工程和水环境的义务，对破坏水网工程和损害水环境的行为", "进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_f6018a5a9fe2_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_f6018a5a9fe2_5 e h a = .listed ↔ covered check_f6018a5a9fe2_5 e h a :=
  covered_iff check_f6018a5a9fe2_5 e h a
example : tests check_f6018a5a9fe2_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第七条（节选）　任何单位和个人都有保护滏阳河设施安全和参加防汛抢险的义务，并有权制止和检举破坏滏阳河设施及污染滏阳河水质的行为。
单位及个人监督权核对
-/
def check_f146e5a771be_7 : Rule := ⟨.unit, "任何单位和个人都有保护滏阳河设施安全和参加防汛抢险的义务，并", "制止和检举破坏滏阳河设施及污染滏阳河水质的行为",
    .stop, [.denounce], none⟩
theorem rule_f146e5a771be_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f146e5a771be_7 e h a = .listed ↔ covered check_f146e5a771be_7 e h a :=
  covered_iff check_f146e5a771be_7 e h a
example : tests check_f146e5a771be_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十四条（节选）　任何单位和个人都有权对违反本条例规定的行为进行制止、举报和投诉。
单位及个人监督权核对
-/
def check_6106e8ddad70_24 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例规定的行为进行制止、举报和投诉",
    .stop, [.report, .complain], none⟩
theorem rule_6106e8ddad70_24 (e : Evidence) (h : Holder) (a : Act) :
    review check_6106e8ddad70_24 e h a = .listed ↔ covered check_6106e8ddad70_24 e h a :=
  covered_iff check_6106e8ddad70_24 e h a
example : tests check_6106e8ddad70_24 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
