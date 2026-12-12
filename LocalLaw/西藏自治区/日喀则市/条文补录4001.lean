import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第八条（节选）　任何单位和个人都有保护城市公园环境和设施设备的义务，对破坏城市公园环境和设施设备的违法行为有权举报。
单位及个人监督权核对
-/
def check_59fb2faa2dd2_8 : Rule := ⟨.unit, "任何单位和个人都有保护城市公园环境和设施设备的义务，对破坏城市公园环境和设施设备的违法行为", "举报",
    .report, [], none⟩
theorem rule_59fb2faa2dd2_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_59fb2faa2dd2_8 e h a = .listed ↔ covered check_59fb2faa2dd2_8 e h a :=
  covered_iff check_59fb2faa2dd2_8 e h a
example : tests check_59fb2faa2dd2_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十条（节选）　任何单位和个人对破坏雅鲁藏布江生态环境的行为有权投诉、举报。
单位及个人监督权核对
-/
def check_9b3688ca4533_10 : Rule := ⟨.unit, "任何单位和个人对破坏雅鲁藏布江生态环境的行为", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_9b3688ca4533_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_9b3688ca4533_10 e h a = .listed ↔ covered check_9b3688ca4533_10 e h a :=
  covered_iff check_9b3688ca4533_10 e h a
example : tests check_9b3688ca4533_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
