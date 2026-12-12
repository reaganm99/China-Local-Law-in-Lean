import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第五条（节选）　任何单位和个人均有保护城市道路的义务，并有权对损坏城市道路的行为进行监督、制止和举报。
单位及个人监督权核对
-/
def check_2a502540e6cd_5 : Rule := ⟨.unit, "任何单位和个人均有保护城市道路的义务，并", "对损坏城市道路的行为进行监督、制止和举报",
    .oversee, [.stop, .report], none⟩
theorem rule_2a502540e6cd_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_2a502540e6cd_5 e h a = .listed ↔ covered check_2a502540e6cd_5 e h a :=
  covered_iff check_2a502540e6cd_5 e h a
example : tests check_2a502540e6cd_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第六条（节选）　任何组织和个人都有权检举和控告侵犯职工劳动权益的行为。
组织及个人监督权核对
-/
def check_429bfc4bafa0_6 : Rule := ⟨.organization, "任何组织和个人都", "检举和控告侵犯职工劳动权益的行为",
    .denounce, [.accuse], none⟩
theorem rule_429bfc4bafa0_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_429bfc4bafa0_6 e h a = .listed ↔ covered check_429bfc4bafa0_6 e h a :=
  covered_iff check_429bfc4bafa0_6 e h a
example : tests check_429bfc4bafa0_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
