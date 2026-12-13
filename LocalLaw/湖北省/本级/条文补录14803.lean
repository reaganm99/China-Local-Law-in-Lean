import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十二条（节选）　供养对象的丧葬事宜，实行集中供养的，由供养服务机构负责办理，
明示承办与办理环节
-/
def check_d1ef06c1e5ea_22 : Rule :=
  ⟨"供养对象的丧葬事宜，实行集中供养的，", false, .agency, "供养服务机构", .operation, "负责办理"⟩
theorem rule_d1ef06c1e5ea_22 (e : Evidence) :
    review check_d1ef06c1e5ea_22 e = .matched ↔ confirmed check_d1ef06c1e5ea_22 e :=
  matched_iff check_d1ef06c1e5ea_22 e
example : tests check_d1ef06c1e5ea_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
