import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第八条（节选）　任何单位和个人都有维护城市市容和环境卫生的义务，有权劝阻和举报破坏城市市容和环境卫生、损坏环境卫生设施的行为。
单位及个人监督权核对
-/
def check_b26aa68bdaf5_8 : Rule := ⟨.unit, "任何单位和个人都有维护城市市容和环境卫生的义务，", "劝阻和举报破坏城市市容和环境卫生、损坏环境卫生设施的行为",
    .dissuade, [.report], none⟩
theorem rule_b26aa68bdaf5_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b26aa68bdaf5_8 e h a = .listed ↔ covered check_b26aa68bdaf5_8 e h a :=
  covered_iff check_b26aa68bdaf5_8 e h a
example : tests check_b26aa68bdaf5_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三十七条（节选）　任何单位和个人发现不文明行为，有权举报、投诉。
单位及个人监督权核对
-/
def check_1af973c245bb_37 : Rule := ⟨.unit, "任何单位和个人发现不文明行为，", "举报、投诉",
    .report, [.complain], none⟩
theorem rule_1af973c245bb_37 (e : Evidence) (h : Holder) (a : Act) :
    review check_1af973c245bb_37 e h a = .listed ↔ covered check_1af973c245bb_37 e h a :=
  covered_iff check_1af973c245bb_37 e h a
example : tests check_1af973c245bb_37 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十条（节选）　任何单位和个人都有依法保护辽河老街历史文化街区的义务，有权对破坏辽河老街历史文化街区的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_02d0249ae2b0_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护辽河老街历史文化街区的义务，", "对破坏辽河老街历史文化街区的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_02d0249ae2b0_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_02d0249ae2b0_10 e h a = .listed ↔ covered check_02d0249ae2b0_10 e h a :=
  covered_iff check_02d0249ae2b0_10 e h a
example : tests check_02d0249ae2b0_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
