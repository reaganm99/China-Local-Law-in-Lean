import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第三十条（节选）　任何单位和个人有权对违反本条例的行为和其他有关违法行为进行检举、控告。
单位及个人监督权核对
-/
def check_8818c79ee13a_30 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为和其他有关违法行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_8818c79ee13a_30 (e : Evidence) (h : Holder) (a : Act) :
    review check_8818c79ee13a_30 e h a = .listed ↔ covered check_8818c79ee13a_30 e h a :=
  covered_iff check_8818c79ee13a_30 e h a
example : tests check_8818c79ee13a_30 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第八条（节选）　任何单位和个人都有保护风景名胜资源和公共设施的义务，有权举报或者劝阻破坏风景名胜资源和公共设施的行为。
单位及个人监督权核对
-/
def check_8682d7e20e7c_8 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源和公共设施的义务，", "举报或者劝阻破坏风景名胜资源和公共设施的行为",
    .report, [.dissuade], none⟩
theorem rule_8682d7e20e7c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_8682d7e20e7c_8 e h a = .listed ↔ covered check_8682d7e20e7c_8 e h a :=
  covered_iff check_8682d7e20e7c_8 e h a
example : tests check_8682d7e20e7c_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第八条（节选）　任何单位和个人都有保护景区景观、资源、环境和公共设施的义务，有权举报或者劝阻破坏景区景观、资源、环境和公共设施的行为。
单位及个人监督权核对
-/
def check_cf28c853c3ef_8 : Rule := ⟨.unit, "任何单位和个人都有保护景区景观、资源、环境和公共设施的义务，", "举报或者劝阻破坏景区景观、资源、环境和公共设施的行为",
    .report, [.dissuade], none⟩
theorem rule_cf28c853c3ef_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_cf28c853c3ef_8 e h a = .listed ↔ covered check_cf28c853c3ef_8 e h a :=
  covered_iff check_cf28c853c3ef_8 e h a
example : tests check_cf28c853c3ef_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
