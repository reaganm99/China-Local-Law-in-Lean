import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十七条（节选）　由市教育部门统一制定
原句承办机关与指定办理环节
-/
def check_7833e3d77cd0_27 : Rule :=
  ⟨"", false, .department, "市教育部门", .drafting, "统一制定"⟩
theorem rule_7833e3d77cd0_27 (e : Evidence) :
    review check_7833e3d77cd0_27 e = .matched ↔ confirmed check_7833e3d77cd0_27 e :=
  matched_iff check_7833e3d77cd0_27 e
example : tests check_7833e3d77cd0_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
