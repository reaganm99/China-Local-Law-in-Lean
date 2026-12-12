import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十八条（节选）　任何单位和个人都有权对破坏、损毁南朝陵墓石刻的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_c90b427a2c0c_18 : Rule := ⟨.unit, "任何单位和个人都", "对破坏、损毁南朝陵墓石刻的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_c90b427a2c0c_18 (e : Evidence) (h : Holder) (a : Act) :
    review check_c90b427a2c0c_18 e h a = .listed ↔ covered check_c90b427a2c0c_18 e h a :=
  covered_iff check_c90b427a2c0c_18 e h a
example : tests check_c90b427a2c0c_18 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第五条（节选）　任何单位和个人有保护三山南山风景区名胜资源和设施的义务，有权制止、举报破坏风景名胜资源和设施的行为。
单位及个人监督权核对
-/
def check_16454eef4f5d_5 : Rule := ⟨.unit, "任何单位和个人有保护三山南山风景区名胜资源和设施的义务，", "制止、举报破坏风景名胜资源和设施的行为",
    .stop, [.report], none⟩
theorem rule_16454eef4f5d_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_16454eef4f5d_5 e h a = .listed ↔ covered check_16454eef4f5d_5 e h a :=
  covered_iff check_16454eef4f5d_5 e h a
example : tests check_16454eef4f5d_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
