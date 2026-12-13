import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第五条（节选）　村民委员会协助乡（镇）人民政府做好农村村民住房规划建设的审查、批准和监督管理等工作，
分工和事项分别核对
-/
def check_0116f0dbdeb8_5 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡（镇）人民政府做好农村村民住房规划建设的审查、批准和监督管理等工作"⟩
theorem rule_0116f0dbdeb8_5 (e : Evidence) :
    review check_0116f0dbdeb8_5 e = .matched ↔ confirmed check_0116f0dbdeb8_5 e :=
  matched_iff check_0116f0dbdeb8_5 e
example : tests check_0116f0dbdeb8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处开展爱国卫生工作，
分工和事项分别核对
-/
def check_ee65727510aa_10 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处开展爱国卫生工作"⟩
theorem rule_ee65727510aa_10 (e : Evidence) :
    review check_ee65727510aa_10 e = .matched ↔ confirmed check_ee65727510aa_10 e :=
  matched_iff check_ee65727510aa_10 e
example : tests check_ee65727510aa_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
