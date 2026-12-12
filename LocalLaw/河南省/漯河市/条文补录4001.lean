import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第三十二条（节选）　对违反本条例的行为，任何单位和个人有权进行投诉、举报。
单位及个人监督权核对
-/
def check_7c1199979800_32 : Rule := ⟨.unit, "对违反本条例的行为，任何单位和个人", "进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_7c1199979800_32 (e : Evidence) (h : Holder) (a : Act) :
    review check_7c1199979800_32 e h a = .listed ↔ covered check_7c1199979800_32 e h a :=
  covered_iff check_7c1199979800_32 e h a
example : tests check_7c1199979800_32 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第九条（节选）　任何单位和个人都有依法保护贾湖遗址的义务，并有权对危害贾湖遗址及其保护设施的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_76d96d07e4de_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护贾湖遗址的义务，并", "对危害贾湖遗址及其保护设施的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_76d96d07e4de_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_76d96d07e4de_9 e h a = .listed ↔ covered check_76d96d07e4de_9 e h a :=
  covered_iff check_76d96d07e4de_9 e h a
example : tests check_76d96d07e4de_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十六条（节选）　对违反本条例的行为，任何单位和个人有权进行投诉、举报。
单位及个人监督权核对
-/
def check_eef22d6a95b2_16 : Rule := ⟨.unit, "对违反本条例的行为，任何单位和个人", "进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_eef22d6a95b2_16 (e : Evidence) (h : Holder) (a : Act) :
    review check_eef22d6a95b2_16 e h a = .listed ↔ covered check_eef22d6a95b2_16 e h a :=
  covered_iff check_eef22d6a95b2_16 e h a
example : tests check_eef22d6a95b2_16 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
