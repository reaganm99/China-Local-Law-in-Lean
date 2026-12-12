import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第七条（节选）　任何单位和个人都有权举报、制止破坏五象岭生态环境和公共设施的行为。
单位及个人监督权核对
-/
def check_ae646ead47a4_7 : Rule := ⟨.unit, "任何单位和个人都", "举报、制止破坏五象岭生态环境和公共设施的行为",
    .report, [.stop], none⟩
theorem rule_ae646ead47a4_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ae646ead47a4_7 e h a = .listed ↔ covered check_ae646ead47a4_7 e h a :=
  covered_iff check_ae646ead47a4_7 e h a
example : tests check_ae646ead47a4_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第七条（节选）　任何单位和个人都有义务保护流域水环境，有权举报污染流域水环境的行为。
单位及个人监督权核对
-/
def check_04302eb74247_7 : Rule := ⟨.unit, "任何单位和个人都有义务保护流域水环境，", "举报污染流域水环境的行为",
    .report, [], none⟩
theorem rule_04302eb74247_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_04302eb74247_7 e h a = .listed ↔ covered check_04302eb74247_7 e h a :=
  covered_iff check_04302eb74247_7 e h a
example : tests check_04302eb74247_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十条（节选）　任何单位和个人都有保护饮用水水源安全的义务，有权对破坏和污染饮用水水源的行为进行检举和控告。
单位及个人监督权核对
-/
def check_0c6ee43ad832_10 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源安全的义务，", "对破坏和污染饮用水水源的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_0c6ee43ad832_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_0c6ee43ad832_10 e h a = .listed ↔ covered check_0c6ee43ad832_10 e h a :=
  covered_iff check_0c6ee43ad832_10 e h a
example : tests check_0c6ee43ad832_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
