import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第六条（节选）　任何单位和个人都有依法保护曾随文化遗址的义务，有权对盗掘、破坏曾随文化遗址等行为进行劝阻、制止和举报。
单位及个人监督权核对
-/
def check_8fa10b9555eb_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护曾随文化遗址的义务，", "对盗掘、破坏曾随文化遗址等行为进行劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_8fa10b9555eb_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8fa10b9555eb_6 e h a = .listed ↔ covered check_8fa10b9555eb_6 e h a :=
  covered_iff check_8fa10b9555eb_6 e h a
example : tests check_8fa10b9555eb_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
