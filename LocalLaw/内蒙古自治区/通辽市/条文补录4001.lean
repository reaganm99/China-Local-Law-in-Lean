import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十五条（节选）　任何单位和个人有权对违反本条例的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_4b196dc35cd1_25 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_4b196dc35cd1_25 (e : Evidence) (h : Holder) (a : Act) :
    review check_4b196dc35cd1_25 e h a = .listed ↔ covered check_4b196dc35cd1_25 e h a :=
  covered_iff check_4b196dc35cd1_25 e h a
example : tests check_4b196dc35cd1_25 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第六条（节选）　任何单位和个人有权对违反本条例的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_b81ffa0b4bf9_6 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_b81ffa0b4bf9_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_b81ffa0b4bf9_6 e h a = .listed ↔ covered check_b81ffa0b4bf9_6 e h a :=
  covered_iff check_b81ffa0b4bf9_6 e h a
example : tests check_b81ffa0b4bf9_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
