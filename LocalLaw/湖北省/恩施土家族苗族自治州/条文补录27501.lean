import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十七条（节选）　由农业农村主管部门责令改正
原句承办机关与指定办理环节
-/
def check_ed6b243ef825_37 : Rule :=
  ⟨"", false, .department, "农业农村主管部门", .order, "责令改正"⟩
theorem rule_ed6b243ef825_37 (e : Evidence) :
    review check_ed6b243ef825_37 e = .matched ↔ confirmed check_ed6b243ef825_37 e :=
  matched_iff check_ed6b243ef825_37 e
example : tests check_ed6b243ef825_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
