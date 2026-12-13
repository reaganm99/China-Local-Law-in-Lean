import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二十六条（节选）　由市人民政府制定
原句承办机关与指定办理环节
-/
def check_06d138934ef5_26 : Rule :=
  ⟨"", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_06d138934ef5_26 (e : Evidence) :
    review check_06d138934ef5_26 e = .matched ↔ confirmed check_06d138934ef5_26 e :=
  matched_iff check_06d138934ef5_26 e
example : tests check_06d138934ef5_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
