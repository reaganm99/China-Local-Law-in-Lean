import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三十八条（节选）　本规定在市人民代表大会会议期间由大会主席团负责解释；
明示承办与办理环节
-/
def check_4900fe93bf39_38 : Rule :=
  ⟨"本规定在市人民代表大会会议期间", false, .presidium, "大会主席团", .response, "负责解释"⟩
theorem rule_4900fe93bf39_38 (e : Evidence) :
    review check_4900fe93bf39_38 e = .matched ↔ confirmed check_4900fe93bf39_38 e :=
  matched_iff check_4900fe93bf39_38 e
example : tests check_4900fe93bf39_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
