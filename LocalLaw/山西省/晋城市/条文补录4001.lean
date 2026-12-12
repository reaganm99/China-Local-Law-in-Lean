import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第三十一条（节选）　任何单位和个人对破坏城市绿化及其设施的行为有权劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_2d6f0502d85c_31 : Rule := ⟨.unit, "任何单位和个人对破坏城市绿化及其设施的行为", "劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_2d6f0502d85c_31 (e : Evidence) (h : Holder) (a : Act) :
    review check_2d6f0502d85c_31 e h a = .listed ↔ covered check_2d6f0502d85c_31 e h a :=
  covered_iff check_2d6f0502d85c_31 e h a
example : tests check_2d6f0502d85c_31 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第六条（节选）　任何单位和个人都有保护流域生态环境的义务，有权对破坏流域生态环境的行为予以劝阻、制止或者举报。
单位及个人监督权核对
-/
def check_597826c4111f_6 : Rule := ⟨.unit, "任何单位和个人都有保护流域生态环境的义务，", "对破坏流域生态环境的行为予以劝阻、制止或者举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_597826c4111f_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_597826c4111f_6 e h a = .listed ↔ covered check_597826c4111f_6 e h a :=
  covered_iff check_597826c4111f_6 e h a
example : tests check_597826c4111f_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
