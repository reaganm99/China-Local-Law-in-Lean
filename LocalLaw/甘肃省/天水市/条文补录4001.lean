import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第八条（节选）　任何单位和个人都有依法保护城区引洮供水工程设施的义务，对损害工程设施、危及工程安全的行为，有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_404384988d46_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护城区引洮供水工程设施的义务，对损害工程设施、危及工程安全的行为，", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_404384988d46_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_404384988d46_8 e h a = .listed ↔ covered check_404384988d46_8 e h a :=
  covered_iff check_404384988d46_8 e h a
example : tests check_404384988d46_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十条（节选）　任何单位和个人都有依法保护大地湾遗址的义务，有权对破坏大地湾遗址的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_a1631e0166f2_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护大地湾遗址的义务，", "对破坏大地湾遗址的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_a1631e0166f2_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a1631e0166f2_10 e h a = .listed ↔ covered check_a1631e0166f2_10 e h a :=
  covered_iff check_a1631e0166f2_10 e h a
example : tests check_a1631e0166f2_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
