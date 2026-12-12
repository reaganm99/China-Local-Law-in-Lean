import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十条（节选）　任何单位和个人都有保护古树名木的义务，对于损害古树名木的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_b3096f3b2d62_10 : Rule := ⟨.unit, "任何单位和个人都有保护古树名木的义务，对于损害古树名木的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_b3096f3b2d62_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_b3096f3b2d62_10 e h a = .listed ↔ covered check_b3096f3b2d62_10 e h a :=
  covered_iff check_b3096f3b2d62_10 e h a
example : tests check_b3096f3b2d62_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十条（节选）　任何单位和个人都有依法保护海丝史迹的义务，有权劝阻、制止、举报破坏海丝史迹的行为。
单位及个人监督权核对
-/
def check_04200050cec4_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护海丝史迹的义务，", "劝阻、制止、举报破坏海丝史迹的行为",
    .dissuade, [.stop, .report], none⟩
theorem rule_04200050cec4_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_04200050cec4_10 e h a = .listed ↔ covered check_04200050cec4_10 e h a :=
  covered_iff check_04200050cec4_10 e h a
example : tests check_04200050cec4_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
