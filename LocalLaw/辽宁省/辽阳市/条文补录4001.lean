import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第八条（节选）　任何单位和个人都有维护城市市容和环境卫生的义务，对破坏城市市容和环境卫生、损坏环境卫生设施的行为，有权进行劝阻、制止、投诉和举报。
单位及个人监督权核对
-/
def check_3e34c64940f9_8 : Rule := ⟨.unit, "任何单位和个人都有维护城市市容和环境卫生的义务，对破坏城市市容和环境卫生、损坏环境卫生设施的行为，", "进行劝阻、制止、投诉和举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_3e34c64940f9_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_3e34c64940f9_8 e h a = .listed ↔ covered check_3e34c64940f9_8 e h a :=
  covered_iff check_3e34c64940f9_8 e h a
example : tests check_3e34c64940f9_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
