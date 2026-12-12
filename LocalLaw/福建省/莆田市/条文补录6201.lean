import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十二条（节选）　城镇新建住宅小区规划和配套中小学校、幼儿园建设方案，应当书面征得县（区）教育主管部门同意。
履行方式限定核对
-/
def check_cd641ea89486_12 : Rule :=
  ⟨"城镇新建住宅小区规划和配套中小学校、幼儿园建设方案，应当", "征得县（区）教育主管部门同意", .written, none⟩
theorem rule_cd641ea89486_12 (e : Evidence) :
    review check_cd641ea89486_12 e = .met ↔ fulfilled check_cd641ea89486_12 e :=
  met_iff check_cd641ea89486_12 e
example : tests check_cd641ea89486_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
