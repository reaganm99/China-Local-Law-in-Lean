import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三条（节选）　由市人民代表大会及其常务委员会制定
原句承办机关与指定办理环节
-/
def check_5da7cfe53458_3 : Rule :=
  ⟨"", false, .standing, "市人民代表大会及其常务委员会", .drafting, "制定"⟩
theorem rule_5da7cfe53458_3 (e : Evidence) :
    review check_5da7cfe53458_3 e = .matched ↔ confirmed check_5da7cfe53458_3 e :=
  matched_iff check_5da7cfe53458_3 e
example : tests check_5da7cfe53458_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
