import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第十条（节选）　任何单位和个人都有保护红碱淖保护区内自然资源和生态环境的义务，有权对破坏、侵占红碱淖保护区的单位和个人进行检举、控告。
单位及个人监督权核对
-/
def check_78dccac06942_10 : Rule := ⟨.unit, "任何单位和个人都有保护红碱淖保护区内自然资源和生态环境的义务，", "对破坏、侵占红碱淖保护区的单位和个人进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_78dccac06942_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_78dccac06942_10 e h a = .listed ↔ covered check_78dccac06942_10 e h a :=
  covered_iff check_78dccac06942_10 e h a
example : tests check_78dccac06942_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十条（节选）　任何单位和个人都有依法保护统万城遗址的义务，并有权对破坏统万城遗址及其保护设施的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_e57a31b82af3_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护统万城遗址的义务，并", "对破坏统万城遗址及其保护设施的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_e57a31b82af3_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_e57a31b82af3_10 e h a = .listed ↔ covered check_e57a31b82af3_10 e h a :=
  covered_iff check_e57a31b82af3_10 e h a
example : tests check_e57a31b82af3_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
