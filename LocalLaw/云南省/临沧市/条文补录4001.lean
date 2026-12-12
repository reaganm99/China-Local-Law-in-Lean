import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十二条（节选）　任何单位和个人都有维护城乡清洁的义务，有权劝阻、投诉、举报损害城乡清洁的行为。
单位及个人监督权核对
-/
def check_8ddda9670c42_12 : Rule := ⟨.unit, "任何单位和个人都有维护城乡清洁的义务，", "劝阻、投诉、举报损害城乡清洁的行为",
    .dissuade, [.complain, .report], none⟩
theorem rule_8ddda9670c42_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_8ddda9670c42_12 e h a = .listed ↔ covered check_8ddda9670c42_12 e h a :=
  covered_iff check_8ddda9670c42_12 e h a
example : tests check_8ddda9670c42_12 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源地的义务，并有权对污染和破坏集中式饮用水水源地的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_4911e91e39dc_8 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源地的义务，并", "对污染和破坏集中式饮用水水源地的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_4911e91e39dc_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_4911e91e39dc_8 e h a = .listed ↔ covered check_4911e91e39dc_8 e h a :=
  covered_iff check_4911e91e39dc_8 e h a
example : tests check_4911e91e39dc_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第八条（节选）　任何单位和个人都有依法保护鲁史古镇的义务，有权劝阻、投诉、举报损害古镇保护的行为。
单位及个人监督权核对
-/
def check_eee20221e20c_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护鲁史古镇的义务，", "劝阻、投诉、举报损害古镇保护的行为",
    .dissuade, [.complain, .report], none⟩
theorem rule_eee20221e20c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_eee20221e20c_8 e h a = .listed ↔ covered check_eee20221e20c_8 e h a :=
  covered_iff check_eee20221e20c_8 e h a
example : tests check_eee20221e20c_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
