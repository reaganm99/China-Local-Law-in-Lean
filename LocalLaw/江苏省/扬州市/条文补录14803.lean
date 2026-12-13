import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十二条（节选）　在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，由政府部门发布统一的企业开工条件，
明示承办与办理环节
-/
def check_e58a39aaac9d_32 : Rule :=
  ⟨"在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，", false, .department, "政府部门", .publication, "发布统一的企业开工条件"⟩
theorem rule_e58a39aaac9d_32 (e : Evidence) :
    review check_e58a39aaac9d_32 e = .matched ↔ confirmed check_e58a39aaac9d_32 e :=
  matched_iff check_e58a39aaac9d_32 e
example : tests check_e58a39aaac9d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
