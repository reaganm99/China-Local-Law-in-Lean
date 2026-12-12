import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第七条（节选）　任何单位和个人都有保护历史文化遗产的义务，对破坏、损害历史文化遗产的行为有权进行投诉和举报。
单位及个人监督权核对
-/
def check_982e49a788dd_7 : Rule := ⟨.unit, "任何单位和个人都有保护历史文化遗产的义务，对破坏、损害历史文化遗产的行为", "进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_982e49a788dd_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_982e49a788dd_7 e h a = .listed ↔ covered check_982e49a788dd_7 e h a :=
  covered_iff check_982e49a788dd_7 e h a
example : tests check_982e49a788dd_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第七条（节选）　任何单位和个人均有依法保护水资源和节约用水的义务，对破坏和污染水资源的行为有权进行制止、检举和控告。
单位及个人监督权核对
-/
def check_e74a124d20f1_7 : Rule := ⟨.unit, "任何单位和个人均有依法保护水资源和节约用水的义务，对破坏和污染水资源的行为", "进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_e74a124d20f1_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_e74a124d20f1_7 e h a = .listed ↔ covered check_e74a124d20f1_7 e h a :=
  covered_iff check_e74a124d20f1_7 e h a
example : tests check_e74a124d20f1_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第七条（节选）　任何单位和个人都有保护湿地公园的义务，有权举报破坏行为。
单位及个人监督权核对
-/
def check_593cb5228a2f_7 : Rule := ⟨.unit, "任何单位和个人都有保护湿地公园的义务，", "举报破坏行为",
    .report, [], none⟩
theorem rule_593cb5228a2f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_593cb5228a2f_7 e h a = .listed ↔ covered check_593cb5228a2f_7 e h a :=
  covered_iff check_593cb5228a2f_7 e h a
example : tests check_593cb5228a2f_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
