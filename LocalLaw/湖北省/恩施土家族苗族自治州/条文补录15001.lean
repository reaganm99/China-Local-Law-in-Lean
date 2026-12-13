import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十二条（节选）　准保护区内已建成的污染严重的建设项目，由生态环境主管部门责令改正；
明示承办与办理环节
-/
def check_ed6b243ef825_12 : Rule :=
  ⟨"准保护区内已建成的污染严重的建设项目，", false, .department, "生态环境主管部门", .order, "责令改正"⟩
theorem rule_ed6b243ef825_12 (e : Evidence) :
    review check_ed6b243ef825_12 e = .matched ↔ confirmed check_ed6b243ef825_12 e :=
  matched_iff check_ed6b243ef825_12 e
example : tests check_ed6b243ef825_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
