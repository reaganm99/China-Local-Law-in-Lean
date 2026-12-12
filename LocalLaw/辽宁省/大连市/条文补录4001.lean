import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第六条（节选）　任何组织和个人对违反劳动和社会保险法律、法规的行为，都有权检举和控告。
组织及个人监督权核对
-/
def check_2b221d147d5a_6 : Rule := ⟨.organization, "任何组织和个人对违反劳动和社会保险法律、法规的行为，都", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_2b221d147d5a_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_2b221d147d5a_6 e h a = .listed ↔ covered check_2b221d147d5a_6 e h a :=
  covered_iff check_2b221d147d5a_6 e h a
example : tests check_2b221d147d5a_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第七条（节选）　任何单位和个人都有享受良好卫生环境的权利并负有维护的义务，对损害环境卫生的行为有权进行劝阻或者举报。
单位及个人监督权核对
-/
def check_48e1b85af5a7_7 : Rule := ⟨.unit, "任何单位和个人都有享受良好卫生环境的权利并负有维护的义务，对损害环境卫生的行为", "进行劝阻或者举报",
    .dissuade, [.report], none⟩
theorem rule_48e1b85af5a7_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_48e1b85af5a7_7 e h a = .listed ↔ covered check_48e1b85af5a7_7 e h a :=
  covered_iff check_48e1b85af5a7_7 e h a
example : tests check_48e1b85af5a7_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第四条（节选）　任何单位和个人都有依法保护引水供水工程设施的义务，并有权制止、检举和控告侵害引水供水工程设施的行为。
单位及个人监督权核对
-/
def check_f432d589e71f_4 : Rule := ⟨.unit, "任何单位和个人都有依法保护引水供水工程设施的义务，并", "制止、检举和控告侵害引水供水工程设施的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_f432d589e71f_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_f432d589e71f_4 e h a = .listed ↔ covered check_f432d589e71f_4 e h a :=
  covered_iff check_f432d589e71f_4 e h a
example : tests check_f432d589e71f_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第二十六条（节选）　任何单位和个人均有保护湿地的义务，对破坏、侵占湿地的行为有权举报和控告。
单位及个人监督权核对
-/
def check_417873be954a_26 : Rule := ⟨.unit, "任何单位和个人均有保护湿地的义务，对破坏、侵占湿地的行为", "举报和控告",
    .report, [.accuse], none⟩
theorem rule_417873be954a_26 (e : Evidence) (h : Holder) (a : Act) :
    review check_417873be954a_26 e h a = .listed ↔ covered check_417873be954a_26 e h a :=
  covered_iff check_417873be954a_26 e h a
example : tests check_417873be954a_26 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第八条（节选）　任何单位和个人都有依法参加防震减灾活动的义务，并有权举报干扰、阻碍、破坏防震减灾活动的行为。
单位及个人监督权核对
-/
def check_ed5be2a05b62_8 : Rule := ⟨.unit, "任何单位和个人都有依法参加防震减灾活动的义务，并", "举报干扰、阻碍、破坏防震减灾活动的行为",
    .report, [], none⟩
theorem rule_ed5be2a05b62_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ed5be2a05b62_8 e h a = .listed ↔ covered check_ed5be2a05b62_8 e h a :=
  covered_iff check_ed5be2a05b62_8 e h a
example : tests check_ed5be2a05b62_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
