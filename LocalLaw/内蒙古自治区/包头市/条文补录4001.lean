import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第七条（节选）　任何单位和个人对义务栽植树木和设施的破坏行为，有权制止和举报。
单位及个人监督权核对
-/
def check_f22c9cd98c73_7 : Rule := ⟨.unit, "任何单位和个人对义务栽植树木和设施的破坏行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_f22c9cd98c73_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f22c9cd98c73_7 e h a = .listed ↔ covered check_f22c9cd98c73_7 e h a :=
  covered_iff check_f22c9cd98c73_7 e h a
example : tests check_f22c9cd98c73_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第八条（节选）　任何单位和个人都有保护湿地生态环境和湿地资源的义务，并有权对损害湿地生态环境和湿地资源的行为进行检举和控告。
单位及个人监督权核对
-/
def check_f60b14a063bb_8 : Rule := ⟨.unit, "任何单位和个人都有保护湿地生态环境和湿地资源的义务，并", "对损害湿地生态环境和湿地资源的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_f60b14a063bb_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_f60b14a063bb_8 e h a = .listed ↔ covered check_f60b14a063bb_8 e h a :=
  covered_iff check_f60b14a063bb_8 e h a
example : tests check_f60b14a063bb_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
