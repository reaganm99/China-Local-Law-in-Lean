import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会修改或者废止的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；
明示承办与办理环节
-/
def check_465b776b4f52_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改或者废止的地方性法规，应当自通过之日起十五日内，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_465b776b4f52_47 (e : Evidence) :
    review check_465b776b4f52_47 e = .matched ↔ confirmed check_465b776b4f52_47 e :=
  matched_iff check_465b776b4f52_47 e
example : tests check_465b776b4f52_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
