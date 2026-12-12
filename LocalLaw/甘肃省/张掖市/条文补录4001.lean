import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第八条（节选）　任何单位和个人有保护农田防护林的义务，有权制止和举报破坏、侵占农田防护林的违法行为。
单位及个人监督权核对
-/
def check_2f7c55b5111f_8 : Rule := ⟨.unit, "任何单位和个人有保护农田防护林的义务，", "制止和举报破坏、侵占农田防护林的违法行为",
    .stop, [.report], none⟩
theorem rule_2f7c55b5111f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_2f7c55b5111f_8 e h a = .listed ↔ covered check_2f7c55b5111f_8 e h a :=
  covered_iff check_2f7c55b5111f_8 e h a
example : tests check_2f7c55b5111f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第五条（节选）　任何单位和个人都有节约和保护地下水的义务，有权对浪费、污染和违法取用地下水等行为进行监督、检举。
单位及个人监督权核对
-/
def check_1df3539796b1_5 : Rule := ⟨.unit, "任何单位和个人都有节约和保护地下水的义务，", "对浪费、污染和违法取用地下水等行为进行监督、检举",
    .oversee, [.denounce], none⟩
theorem rule_1df3539796b1_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_1df3539796b1_5 e h a = .listed ↔ covered check_1df3539796b1_5 e h a :=
  covered_iff check_1df3539796b1_5 e h a
example : tests check_1df3539796b1_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第八条（节选）　任何单位和个人对破坏城市绿化及绿化设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_5a6c76bd6ca1_8 : Rule := ⟨.unit, "任何单位和个人对破坏城市绿化及绿化设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_5a6c76bd6ca1_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_5a6c76bd6ca1_8 e h a = .listed ↔ covered check_5a6c76bd6ca1_8 e h a :=
  covered_iff check_5a6c76bd6ca1_8 e h a
example : tests check_5a6c76bd6ca1_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
