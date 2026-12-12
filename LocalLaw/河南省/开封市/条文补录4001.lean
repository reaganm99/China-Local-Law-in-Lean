import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第六条（节选）　任何单位和个人都有权对破坏开封古城的行为制止和举报。
单位及个人监督权核对
-/
def check_fdace2a45291_6 : Rule := ⟨.unit, "任何单位和个人都", "对破坏开封古城的行为制止和举报",
    .stop, [.report], none⟩
theorem rule_fdace2a45291_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_fdace2a45291_6 e h a = .listed ↔ covered check_fdace2a45291_6 e h a :=
  covered_iff check_fdace2a45291_6 e h a
example : tests check_fdace2a45291_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三十三条（节选）　对违反本条例的行为，任何组织和个人都有权向有关部门检举或者投诉。
组织及个人监督权核对
-/
def check_07ae270b0e0c_33 : Rule := ⟨.organization, "对违反本条例的行为，任何组织和个人都", "向有关部门检举或者投诉",
    .denounce, [.complain], some "有关部门"⟩
theorem rule_07ae270b0e0c_33 (e : Evidence) (h : Holder) (a : Act) :
    review check_07ae270b0e0c_33 e h a = .listed ↔ covered check_07ae270b0e0c_33 e h a :=
  covered_iff check_07ae270b0e0c_33 e h a
example : tests check_07ae270b0e0c_33 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第九条（节选）　任何单位和个人都有依法保护城市饮用水水源的义务，并有权对破坏和污染城市饮用水水源的行为进行制止和举报。
单位及个人监督权核对
-/
def check_bf13622f74fc_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护城市饮用水水源的义务，并", "对破坏和污染城市饮用水水源的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_bf13622f74fc_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_bf13622f74fc_9 e h a = .listed ↔ covered check_bf13622f74fc_9 e h a :=
  covered_iff check_bf13622f74fc_9 e h a
example : tests check_bf13622f74fc_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第八条（节选）　任何单位和个人都有权对损害河湖的行为进行检举和举报。
单位及个人监督权核对
-/
def check_f8defeea56dd_8 : Rule := ⟨.unit, "任何单位和个人都", "对损害河湖的行为进行检举和举报",
    .denounce, [.report], none⟩
theorem rule_f8defeea56dd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_f8defeea56dd_8 e h a = .listed ↔ covered check_f8defeea56dd_8 e h a :=
  covered_iff check_f8defeea56dd_8 e h a
example : tests check_f8defeea56dd_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
