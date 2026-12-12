import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十五条（节选）　开发区内的社会团体和企业、事业单位招用职工时，在同等条件下，应当优先录用归侨、侨眷及其子女。
履行方式限定核对
-/
def check_da0d7566ae59_35 : Rule :=
  ⟨"开发区内的社会团体和企业、事业单位招用职工时，在同等条件下，应当", "录用归侨、侨眷及其子女", .priority, none⟩
theorem rule_da0d7566ae59_35 (e : Evidence) :
    review check_da0d7566ae59_35 e = .met ↔ fulfilled check_da0d7566ae59_35 e :=
  met_iff check_da0d7566ae59_35 e
example : tests check_da0d7566ae59_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
