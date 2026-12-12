import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十五条（节选）　管线经营者、所有权人应当及时清除管、线、箱、杆架等废弃物。
履行时间限定核对
-/
def check_1afae8ff2aa6_15 : Rule :=
  ⟨"管线经营者、所有权人应当", "清除管、线、箱、杆架等废弃物", .timely, none⟩
theorem rule_1afae8ff2aa6_15 (e : Evidence) :
    review check_1afae8ff2aa6_15 e = .met ↔ fulfilled check_1afae8ff2aa6_15 e :=
  met_iff check_1afae8ff2aa6_15 e
example : tests check_1afae8ff2aa6_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十九条（节选）　造成物料泄漏、遗撒的，运输者应当及时清理。
履行时间限定核对
-/
def check_1afae8ff2aa6_19 : Rule :=
  ⟨"造成物料泄漏、遗撒的，运输者应当", "清理", .timely, none⟩
theorem rule_1afae8ff2aa6_19 (e : Evidence) :
    review check_1afae8ff2aa6_19 e = .met ↔ fulfilled check_1afae8ff2aa6_19 e :=
  met_iff check_1afae8ff2aa6_19 e
example : tests check_1afae8ff2aa6_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
