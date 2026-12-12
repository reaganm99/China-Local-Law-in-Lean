import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第八条（节选）　任何单位和个人都有保护李庄古镇的义务，并有权对破坏李庄古镇的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_d25f127fa427_8 : Rule := ⟨.unit, "任何单位和个人都有保护李庄古镇的义务，并", "对破坏李庄古镇的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_d25f127fa427_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_d25f127fa427_8 e h a = .listed ↔ covered check_d25f127fa427_8 e h a :=
  covered_iff check_d25f127fa427_8 e h a
example : tests check_d25f127fa427_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第七条（节选）　任何单位和个人都有保护蜀南竹海风景名胜区的义务，有权劝阻、举报破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_f07a1a038f03_7 : Rule := ⟨.unit, "任何单位和个人都有保护蜀南竹海风景名胜区的义务，", "劝阻、举报破坏风景名胜资源的行为",
    .dissuade, [.report], none⟩
theorem rule_f07a1a038f03_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f07a1a038f03_7 e h a = .listed ↔ covered check_f07a1a038f03_7 e h a :=
  covered_iff check_f07a1a038f03_7 e h a
example : tests check_f07a1a038f03_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
