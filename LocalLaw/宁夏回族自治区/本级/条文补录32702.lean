import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十四条（节选）　由大会全体会议决定
原句承办机关与指定办理环节
-/
def check_0d2d23e4876d_14 : Rule :=
  ⟨"", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_0d2d23e4876d_14 (e : Evidence) :
    review check_0d2d23e4876d_14 e = .matched ↔ confirmed check_0d2d23e4876d_14 e :=
  matched_iff check_0d2d23e4876d_14 e
example : tests check_0d2d23e4876d_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
