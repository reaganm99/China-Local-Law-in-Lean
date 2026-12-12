import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第七条（节选）　任何单位和个人对破坏城市园林绿化及其设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_861956b7227f_7 : Rule := ⟨.unit, "任何单位和个人对破坏城市园林绿化及其设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_861956b7227f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_861956b7227f_7 e h a = .listed ↔ covered check_861956b7227f_7 e h a :=
  covered_iff check_861956b7227f_7 e h a
example : tests check_861956b7227f_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第九条（节选）　任何单位和个人都有依法保护红色革命遗址遗迹的义务，有权检举和制止刻划、涂污、破坏、损毁红色革命遗址遗迹的行为。
单位及个人监督权核对
-/
def check_51abef99a56e_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护红色革命遗址遗迹的义务，", "检举和制止刻划、涂污、破坏、损毁红色革命遗址遗迹的行为",
    .denounce, [.stop], none⟩
theorem rule_51abef99a56e_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_51abef99a56e_9 e h a = .listed ↔ covered check_51abef99a56e_9 e h a :=
  covered_iff check_51abef99a56e_9 e h a
example : tests check_51abef99a56e_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
