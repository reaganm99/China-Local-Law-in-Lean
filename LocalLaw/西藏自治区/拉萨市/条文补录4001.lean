import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第八条（节选）　任何单位和个人都有保护城市供水水源和供水设施的义务，有权对污染城市供水水源、损坏供水设施、违法用水及损害用户权益的行为进行举报投诉。
单位及个人监督权核对
-/
def check_5dca7e863091_8 : Rule := ⟨.unit, "任何单位和个人都有保护城市供水水源和供水设施的义务，", "对污染城市供水水源、损坏供水设施、违法用水及损害用户权益的行为进行举报投诉",
    .report, [.complain], none⟩
theorem rule_5dca7e863091_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_5dca7e863091_8 e h a = .listed ↔ covered check_5dca7e863091_8 e h a :=
  covered_iff check_5dca7e863091_8 e h a
example : tests check_5dca7e863091_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第九条（节选）　任何单位和个人都有维护民族团结的义务，有权举报破坏民族团结进步的行为。
单位及个人监督权核对
-/
def check_aab9b8466081_9 : Rule := ⟨.unit, "任何单位和个人都有维护民族团结的义务，", "举报破坏民族团结进步的行为",
    .report, [], none⟩
theorem rule_aab9b8466081_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_aab9b8466081_9 e h a = .listed ↔ covered check_aab9b8466081_9 e h a :=
  covered_iff check_aab9b8466081_9 e h a
example : tests check_aab9b8466081_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第七条（节选）　任何单位和个人都有保护水利工程及设施的义务，有权制止和检举破坏水利工程及设施的行为。
单位及个人监督权核对
-/
def check_f6f1d07f3e52_7 : Rule := ⟨.unit, "任何单位和个人都有保护水利工程及设施的义务，", "制止和检举破坏水利工程及设施的行为",
    .stop, [.denounce], none⟩
theorem rule_f6f1d07f3e52_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f6f1d07f3e52_7 e h a = .listed ↔ covered check_f6f1d07f3e52_7 e h a :=
  covered_iff check_f6f1d07f3e52_7 e h a
example : tests check_f6f1d07f3e52_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第九条（节选）　任何组织和个人均有权对损害老城区的行为进行举报。
组织及个人监督权核对
-/
def check_f03be32c6508_9 : Rule := ⟨.organization, "任何组织和个人均", "对损害老城区的行为进行举报",
    .report, [], none⟩
theorem rule_f03be32c6508_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f03be32c6508_9 e h a = .listed ↔ covered check_f03be32c6508_9 e h a :=
  covered_iff check_f03be32c6508_9 e h a
example : tests check_f03be32c6508_9 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
