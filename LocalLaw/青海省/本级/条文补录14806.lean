import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第五条（节选）　户外广告的设置规划，由县级以上人民政府统一组织编制，
明示承办与办理环节
-/
def check_0466b24a3275_5 : Rule :=
  ⟨"户外广告的设置规划，", false, .government, "县级以上人民政府", .operation, "统一组织编制"⟩
theorem rule_0466b24a3275_5 (e : Evidence) :
    review check_0466b24a3275_5 e = .matched ↔ confirmed check_0466b24a3275_5 e :=
  matched_iff check_0466b24a3275_5 e
example : tests check_0466b24a3275_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
