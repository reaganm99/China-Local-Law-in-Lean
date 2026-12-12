import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十条（节选）　任何单位和个人有义务维护市容整洁、保持环境卫生，对破坏市容和环境卫生、毁坏城市公共设施的行为有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_8af785fc3947_10 : Rule := ⟨.unit, "任何单位和个人有义务维护市容整洁、保持环境卫生，对破坏市容和环境卫生、毁坏城市公共设施的行为", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_8af785fc3947_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_8af785fc3947_10 e h a = .listed ↔ covered check_8af785fc3947_10 e h a :=
  covered_iff check_8af785fc3947_10 e h a
example : tests check_8af785fc3947_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第十七条（节选）　任何单位和个人对违反爱国卫生工作的行为有权予以劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_76e8e76704ba_17 : Rule := ⟨.unit, "任何单位和个人对违反爱国卫生工作的行为", "予以劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_76e8e76704ba_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_76e8e76704ba_17 e h a = .listed ↔ covered check_76e8e76704ba_17 e h a :=
  covered_iff check_76e8e76704ba_17 e h a
example : tests check_76e8e76704ba_17 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
