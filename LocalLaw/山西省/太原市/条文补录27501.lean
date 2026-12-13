import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第九条（节选）　由市绿化东西山管理机构负责组织造林绿化
原句承办机关与指定办理环节
-/
def check_12753e8c963d_9 : Rule :=
  ⟨"", false, .agency, "市绿化东西山管理机构", .operation, "负责组织造林绿化"⟩
theorem rule_12753e8c963d_9 (e : Evidence) :
    review check_12753e8c963d_9 e = .matched ↔ confirmed check_12753e8c963d_9 e :=
  matched_iff check_12753e8c963d_9 e
example : tests check_12753e8c963d_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
