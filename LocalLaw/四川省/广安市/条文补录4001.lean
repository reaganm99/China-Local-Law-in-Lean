import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第八条（节选）　任何单位和个人都有权制止、投诉和举报侵占绿地、损害绿化及其设施的行为。
单位及个人监督权核对
-/
def check_95a3f9332520_8 : Rule := ⟨.unit, "任何单位和个人都", "制止、投诉和举报侵占绿地、损害绿化及其设施的行为",
    .stop, [.complain, .report], none⟩
theorem rule_95a3f9332520_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_95a3f9332520_8 e h a = .listed ↔ covered check_95a3f9332520_8 e h a :=
  covered_iff check_95a3f9332520_8 e h a
example : tests check_95a3f9332520_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第八条（节选）　任何单位和个人对损害市容环境卫生的行为有权劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_74345f4028a3_8 : Rule := ⟨.unit, "任何单位和个人对损害市容环境卫生的行为", "劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_74345f4028a3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_74345f4028a3_8 e h a = .listed ↔ covered check_74345f4028a3_8 e h a :=
  covered_iff check_74345f4028a3_8 e h a
example : tests check_74345f4028a3_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第七条（节选）　任何单位和个人都有保护饮用水水源、供水设施和节约用水的义务，并有权对损害饮用水安全的行为进行制止和检举。
单位及个人监督权核对
-/
def check_6d672fd32cbf_7 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源、供水设施和节约用水的义务，并", "对损害饮用水安全的行为进行制止和检举",
    .stop, [.denounce], none⟩
theorem rule_6d672fd32cbf_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_6d672fd32cbf_7 e h a = .listed ↔ covered check_6d672fd32cbf_7 e h a :=
  covered_iff check_6d672fd32cbf_7 e h a
example : tests check_6d672fd32cbf_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第九条（节选）　任何组织和个人都有保护邓小平故里历史文化遗存的义务，对破坏、损害邓小平故里历史文化遗存的行为有权劝阻和举报。
组织及个人监督权核对
-/
def check_23d23624f703_9 : Rule := ⟨.organization, "任何组织和个人都有保护邓小平故里历史文化遗存的义务，对破坏、损害邓小平故里历史文化遗存的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_23d23624f703_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_23d23624f703_9 e h a = .listed ↔ covered check_23d23624f703_9 e h a :=
  covered_iff check_23d23624f703_9 e h a
example : tests check_23d23624f703_9 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
