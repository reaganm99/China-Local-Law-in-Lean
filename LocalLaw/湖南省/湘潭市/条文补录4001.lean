import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第八条（节选）　任何单位和个人都有享受良好绿化环境的权利，对破坏城市绿化及其设施的行为有权依法劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_5ac078019551_8 : Rule := ⟨.unit, "任何单位和个人都有享受良好绿化环境的权利，对破坏城市绿化及其设施的行为", "依法劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_5ac078019551_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_5ac078019551_8 e h a = .listed ↔ covered check_5ac078019551_8 e h a :=
  covered_iff check_5ac078019551_8 e h a
example : tests check_5ac078019551_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
