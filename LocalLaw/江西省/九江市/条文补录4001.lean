import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第九条（节选）　任何单位和个人有维护城市市容的义务，有权劝阻、批评和举报违反城市市容管理的行为。
单位及个人监督权核对
-/
def check_61f000019b6e_9 : Rule := ⟨.unit, "任何单位和个人有维护城市市容的义务，", "劝阻、批评和举报违反城市市容管理的行为",
    .dissuade, [.criticize, .report], none⟩
theorem rule_61f000019b6e_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_61f000019b6e_9 e h a = .listed ↔ covered check_61f000019b6e_9 e h a :=
  covered_iff check_61f000019b6e_9 e h a
example : tests check_61f000019b6e_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
