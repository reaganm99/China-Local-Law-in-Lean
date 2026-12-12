import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十五条（节选）　用户逾期未交纳热费的，供热企业应当书面催告，
履行方式限定核对
-/
def check_48a761f06ac4_25 : Rule :=
  ⟨"用户逾期未交纳热费的，供热企业应当", "催告", .written, none⟩
theorem rule_48a761f06ac4_25 (e : Evidence) :
    review check_48a761f06ac4_25 e = .met ↔ fulfilled check_48a761f06ac4_25 e :=
  met_iff check_48a761f06ac4_25 e
example : tests check_48a761f06ac4_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十九条（节选）　发生塌陷、破损、隆起等情况的，管理维护者应当及时整修。
履行时间限定核对
-/
def check_0321c164980a_19 : Rule :=
  ⟨"发生塌陷、破损、隆起等情况的，管理维护者应当", "整修", .timely, none⟩
theorem rule_0321c164980a_19 (e : Evidence) :
    review check_0321c164980a_19 e = .met ↔ fulfilled check_0321c164980a_19 e :=
  met_iff check_0321c164980a_19 e
example : tests check_0321c164980a_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
