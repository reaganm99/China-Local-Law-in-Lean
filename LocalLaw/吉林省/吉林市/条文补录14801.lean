import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十二条（节选）　拆迁地域内有学校的，由建设单位负责拆迁重建；
明示承办与办理环节
-/
def check_ee55bc2ed5d7_12 : Rule :=
  ⟨"拆迁地域内有学校的，", false, .unit, "建设单位", .operation, "负责拆迁重建"⟩
theorem rule_ee55bc2ed5d7_12 (e : Evidence) :
    review check_ee55bc2ed5d7_12 e = .matched ↔ confirmed check_ee55bc2ed5d7_12 e :=
  matched_iff check_ee55bc2ed5d7_12 e
example : tests check_ee55bc2ed5d7_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
