import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十八条（节选）　年度立法计划应当优先列入推动高质量发展或者重点领域、新兴领域、涉及重大民生事项、社会关注度较高的项目，
履行方式限定核对
-/
def check_0bcc604ae9f4_18 : Rule :=
  ⟨"年度立法计划应当", "列入推动高质量发展或者重点领域、新兴领域、涉及重大民生事项、社会关注度较高的项目", .priority, none⟩
theorem rule_0bcc604ae9f4_18 (e : Evidence) :
    review check_0bcc604ae9f4_18 e = .met ↔ fulfilled check_0bcc604ae9f4_18 e :=
  met_iff check_0bcc604ae9f4_18 e
example : tests check_0bcc604ae9f4_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第十九条（节选）　持有家政服务证的家政服务人员提供家政服务时应当主动出示服务证。
履行方式限定核对
-/
def check_fe5edb0236a4_19 : Rule :=
  ⟨"持有家政服务证的家政服务人员提供家政服务时应当", "出示服务证", .proactive, none⟩
theorem rule_fe5edb0236a4_19 (e : Evidence) :
    review check_fe5edb0236a4_19 e = .met ↔ fulfilled check_fe5edb0236a4_19 e :=
  met_iff check_fe5edb0236a4_19 e
example : tests check_fe5edb0236a4_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
