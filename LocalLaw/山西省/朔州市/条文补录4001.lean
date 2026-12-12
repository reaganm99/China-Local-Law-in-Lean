import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第九条（节选）　任何单位和个人都有保护湿地公园生态环境和湿地资源的义务，有权对破坏湿地公园生态环境和湿地资源的行为进行制止和举报。
单位及个人监督权核对
-/
def check_e0fcf0415bfe_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地公园生态环境和湿地资源的义务，", "对破坏湿地公园生态环境和湿地资源的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_e0fcf0415bfe_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_e0fcf0415bfe_9 e h a = .listed ↔ covered check_e0fcf0415bfe_9 e h a :=
  covered_iff check_e0fcf0415bfe_9 e h a
example : tests check_e0fcf0415bfe_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十一条（节选）　任何单位和个人都有依法保护泉域水资源的义务，有权对污染和破坏泉域水资源的行为进行举报。
单位及个人监督权核对
-/
def check_06ea2ab4fc2d_11 : Rule := ⟨.unit, "任何单位和个人都有依法保护泉域水资源的义务，", "对污染和破坏泉域水资源的行为进行举报",
    .report, [], none⟩
theorem rule_06ea2ab4fc2d_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_06ea2ab4fc2d_11 e h a = .listed ↔ covered check_06ea2ab4fc2d_11 e h a :=
  covered_iff check_06ea2ab4fc2d_11 e h a
example : tests check_06ea2ab4fc2d_11 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第八条（节选）　任何组织和个人都有依法保护长城及古堡的义务，有权对破坏长城及古堡的行为进行劝阻和举报。
组织及个人监督权核对
-/
def check_daef48505913_8 : Rule := ⟨.organization, "任何组织和个人都有依法保护长城及古堡的义务，", "对破坏长城及古堡的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_daef48505913_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_daef48505913_8 e h a = .listed ↔ covered check_daef48505913_8 e h a :=
  covered_iff check_daef48505913_8 e h a
example : tests check_daef48505913_8 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
