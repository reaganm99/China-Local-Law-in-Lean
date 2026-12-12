import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十三条（节选）　任何单位和个人对违反历史文化街区相关法律、法规的行为有权进行投诉和举报。
单位及个人监督权核对
-/
def check_32044757cabb_13 : Rule := ⟨.unit, "任何单位和个人对违反历史文化街区相关法律、法规的行为", "进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_32044757cabb_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_32044757cabb_13 e h a = .listed ↔ covered check_32044757cabb_13 e h a :=
  covered_iff check_32044757cabb_13 e h a
example : tests check_32044757cabb_13 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第九条（节选）　任何单位和个人都有权制止、投诉和举报破坏凤堰梯田及其保护设施的行为。
单位及个人监督权核对
-/
def check_f31e7a2909a0_9 : Rule := ⟨.unit, "任何单位和个人都", "制止、投诉和举报破坏凤堰梯田及其保护设施的行为",
    .stop, [.complain, .report], none⟩
theorem rule_f31e7a2909a0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f31e7a2909a0_9 e h a = .listed ↔ covered check_f31e7a2909a0_9 e h a :=
  covered_iff check_f31e7a2909a0_9 e h a
example : tests check_f31e7a2909a0_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第七条（节选）　任何单位和个人都有权对违反河道管理法律法规的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_37668a2b39dc_7 : Rule := ⟨.unit, "任何单位和个人都", "对违反河道管理法律法规的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_37668a2b39dc_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_37668a2b39dc_7 e h a = .listed ↔ covered check_37668a2b39dc_7 e h a :=
  covered_iff check_37668a2b39dc_7 e h a
example : tests check_37668a2b39dc_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
