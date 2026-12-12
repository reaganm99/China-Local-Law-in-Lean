import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第八条（节选）　任何单位和个人都有权对破坏历史文化名城保护对象的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_58cdca8ade8f_8 : Rule := ⟨.unit, "任何单位和个人都", "对破坏历史文化名城保护对象的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_58cdca8ade8f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_58cdca8ade8f_8 e h a = .listed ↔ covered check_58cdca8ade8f_8 e h a :=
  covered_iff check_58cdca8ade8f_8 e h a
example : tests check_58cdca8ade8f_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第四十条（节选）　对于违反城市更新相关规定的行为，任何单位和个人有权向市、县级人民政府及其有关部门投诉、举报；
单位及个人监督权核对
-/
def check_37a0abc9ece6_40 : Rule := ⟨.unit, "对于违反城市更新相关规定的行为，任何单位和个人", "向市、县级人民政府及其有关部门投诉、举报",
    .complain, [.report], some "市、县级人民政府及其有关部门"⟩
theorem rule_37a0abc9ece6_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_37a0abc9ece6_40 e h a = .listed ↔ covered check_37a0abc9ece6_40 e h a :=
  covered_iff check_37a0abc9ece6_40 e h a
example : tests check_37a0abc9ece6_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第六条（节选）　任何单位和个人都有保护河道堤防安全和参加防汛抢险的义务，有权对违反河道管理法律法规的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_75e68386fdae_6 : Rule := ⟨.unit, "任何单位和个人都有保护河道堤防安全和参加防汛抢险的义务，", "对违反河道管理法律法规的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_75e68386fdae_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_75e68386fdae_6 e h a = .listed ↔ covered check_75e68386fdae_6 e h a :=
  covered_iff check_75e68386fdae_6 e h a
example : tests check_75e68386fdae_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
