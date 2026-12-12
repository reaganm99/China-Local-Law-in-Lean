import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第九条（节选）　任何单位和个人都有保护古树名木的义务，有权制止和举报损害古树名木的行为。
单位及个人监督权核对
-/
def check_b1187f136563_9 : Rule := ⟨.unit, "任何单位和个人都有保护古树名木的义务，", "制止和举报损害古树名木的行为",
    .stop, [.report], none⟩
theorem rule_b1187f136563_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b1187f136563_9 e h a = .listed ↔ covered check_b1187f136563_9 e h a :=
  covered_iff check_b1187f136563_9 e h a
example : tests check_b1187f136563_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十八条（节选）　任何单位和个人对违反本条例的行为，均有权向水行政主管部门和环境保护行政主管部门举报。
单位及个人监督权核对
-/
def check_df5ebb7a5476_28 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，均", "向水行政主管部门和环境保护行政主管部门举报",
    .report, [], some "水行政主管部门和环境保护行政主管部门"⟩
theorem rule_df5ebb7a5476_28 (e : Evidence) (h : Holder) (a : Act) :
    review check_df5ebb7a5476_28 e h a = .listed ↔ covered check_df5ebb7a5476_28 e h a :=
  covered_iff check_df5ebb7a5476_28 e h a
example : tests check_df5ebb7a5476_28 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第六条（节选）　任何单位和个人都有权对违反本条例规定的行为进行投诉和举报。
单位及个人监督权核对
-/
def check_8d38ffc76a67_6 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例规定的行为进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_8d38ffc76a67_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8d38ffc76a67_6 e h a = .listed ↔ covered check_8d38ffc76a67_6 e h a :=
  covered_iff check_8d38ffc76a67_6 e h a
example : tests check_8d38ffc76a67_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
