import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第七条（节选）　任何单位和个人都有保护保护区内自然资源和自然环境的义务，有权对破坏自然环境、侵占自然资源的行为进行检举、控告。
单位及个人监督权核对
-/
def check_f3c4a32e9515_7 : Rule := ⟨.unit, "任何单位和个人都有保护保护区内自然资源和自然环境的义务，", "对破坏自然环境、侵占自然资源的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_f3c4a32e9515_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f3c4a32e9515_7 e h a = .listed ↔ covered check_f3c4a32e9515_7 e h a :=
  covered_iff check_f3c4a32e9515_7 e h a
example : tests check_f3c4a32e9515_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第八条（节选）　任何单位和个人都有保护集中式饮用水水源的义务，有权对污染集中式饮用水水源和损害其保护设施的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_0e6a442b04a8_8 : Rule := ⟨.unit, "任何单位和个人都有保护集中式饮用水水源的义务，", "对污染集中式饮用水水源和损害其保护设施的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_0e6a442b04a8_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0e6a442b04a8_8 e h a = .listed ↔ covered check_0e6a442b04a8_8 e h a :=
  covered_iff check_0e6a442b04a8_8 e h a
example : tests check_0e6a442b04a8_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
