import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会通过的法规由常务委员会解释。
明示承办与办理环节
-/
def check_0e62c40738f6_51 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_0e62c40738f6_51 (e : Evidence) :
    review check_0e62c40738f6_51 e = .matched ↔ confirmed check_0e62c40738f6_51 e :=
  matched_iff check_0e62c40738f6_51 e
example : tests check_0e62c40738f6_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十六条（节选）　洋澜湖水质应当限期达到水功能区划所确定的国家地表水Ⅲ类标准，具体方案由市人民政府组织制定实施。
明示承办与办理环节
-/
def check_2def3514f422_36 : Rule :=
  ⟨"洋澜湖水质应当限期达到水功能区划所确定的国家地表水Ⅲ类标准，具体方案", false, .government, "市人民政府", .operation, "组织制定实施"⟩
theorem rule_2def3514f422_36 (e : Evidence) :
    review check_2def3514f422_36 e = .matched ↔ confirmed check_2def3514f422_36 e :=
  matched_iff check_2def3514f422_36 e
example : tests check_2def3514f422_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
