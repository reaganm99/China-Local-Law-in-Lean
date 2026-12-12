import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十三条（节选）　列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，由常务委员会主任会议决定。
明示承办与办理环节
-/
def check_ccda66aa0b63_43 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，", false, .meeting, "常务委员会主任会议", .decision, "决定"⟩
theorem rule_ccda66aa0b63_43 (e : Evidence) :
    review check_ccda66aa0b63_43 e = .matched ↔ confirmed check_ccda66aa0b63_43 e :=
  matched_iff check_ccda66aa0b63_43 e
example : tests check_ccda66aa0b63_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第八条（节选）　燃气工程的勘查、设计、施工和监理应当由具备相应资质等级的单位承担。
明示承办与办理环节
-/
def check_a9765f70e928_8 : Rule :=
  ⟨"燃气工程的勘查、设计、施工和监理应当", false, .unit, "具备相应资质等级的单位", .operation, "承担"⟩
theorem rule_a9765f70e928_8 (e : Evidence) :
    review check_a9765f70e928_8 e = .matched ↔ confirmed check_a9765f70e928_8 e :=
  matched_iff check_a9765f70e928_8 e
example : tests check_a9765f70e928_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
