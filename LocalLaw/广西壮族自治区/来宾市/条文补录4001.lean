import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第九条（节选）　任何单位和个人都有义务保护北之江流域水资源，有权制止、举报和投诉破坏水资源的行为。
单位及个人监督权核对
-/
def check_657404751534_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护北之江流域水资源，", "制止、举报和投诉破坏水资源的行为",
    .stop, [.report, .complain], none⟩
theorem rule_657404751534_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_657404751534_9 e h a = .listed ↔ covered check_657404751534_9 e h a :=
  covered_iff check_657404751534_9 e h a
example : tests check_657404751534_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十一条（节选）　任何单位和个人都有义务依法保护忻城土司文化遗产，有权制止、举报和投诉破坏、损害文化遗产的行为。
单位及个人监督权核对
-/
def check_d6eb366b492e_11 : Rule := ⟨.unit, "任何单位和个人都有义务依法保护忻城土司文化遗产，", "制止、举报和投诉破坏、损害文化遗产的行为",
    .stop, [.report, .complain], none⟩
theorem rule_d6eb366b492e_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_d6eb366b492e_11 e h a = .listed ↔ covered check_d6eb366b492e_11 e h a :=
  covered_iff check_d6eb366b492e_11 e h a
example : tests check_d6eb366b492e_11 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第五条（节选）　任何单位和个人都有权制止、举报和投诉破坏高层建筑消防安全的行为。
单位及个人监督权核对
-/
def check_414f7201db68_5 : Rule := ⟨.unit, "任何单位和个人都", "制止、举报和投诉破坏高层建筑消防安全的行为",
    .stop, [.report, .complain], none⟩
theorem rule_414f7201db68_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_414f7201db68_5 e h a = .listed ↔ covered check_414f7201db68_5 e h a :=
  covered_iff check_414f7201db68_5 e h a
example : tests check_414f7201db68_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
