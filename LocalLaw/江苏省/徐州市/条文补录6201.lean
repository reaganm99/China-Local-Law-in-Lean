import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三十七条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止、举报、投诉，相关部门应当及时处理。
履行时间限定核对
-/
def check_ff3fe3fcde9a_37 : Rule :=
  ⟨"任何单位和个人有权对不文明行为进行劝阻、制止、举报、投诉，相关部门应当", "处理", .timely, none⟩
theorem rule_ff3fe3fcde9a_37 (e : Evidence) :
    review check_ff3fe3fcde9a_37 e = .met ↔ fulfilled check_ff3fe3fcde9a_37 e :=
  met_iff check_ff3fe3fcde9a_37 e
example : tests check_ff3fe3fcde9a_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十四条（节选）　对危及公共安全、人身或者重大财产安全的紧急警情，应当优先处置，
履行方式限定核对
-/
def check_352ab8a51149_24 : Rule :=
  ⟨"对危及公共安全、人身或者重大财产安全的紧急警情，应当", "处置", .priority, none⟩
theorem rule_352ab8a51149_24 (e : Evidence) :
    review check_352ab8a51149_24 e = .met ↔ fulfilled check_352ab8a51149_24 e :=
  met_iff check_352ab8a51149_24 e
example : tests check_352ab8a51149_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十四条（节选）　市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）对重大行政决策、突发事件或者重大舆情信息，应当主动进行具有针对性、科学性、权威性的宣传解读或者宣传引导，
履行方式限定核对
-/
def check_a94ebaa7eec6_14 : Rule :=
  ⟨"市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）对重大行政决策、突发事件或者重大舆情信息，应当", "进行具有针对性、科学性、权威性的宣传解读或者宣传引导", .proactive, none⟩
theorem rule_a94ebaa7eec6_14 (e : Evidence) :
    review check_a94ebaa7eec6_14 e = .met ↔ fulfilled check_a94ebaa7eec6_14 e :=
  met_iff check_a94ebaa7eec6_14 e
example : tests check_a94ebaa7eec6_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
