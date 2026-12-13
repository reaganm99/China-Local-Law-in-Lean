import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十四条（节选）　由常务委员会主任会议决定列入常务委员会会议议程
原句承办机关与指定办理环节
-/
def check_3cb1c0258161_54 : Rule :=
  ⟨"", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_3cb1c0258161_54 (e : Evidence) :
    review check_3cb1c0258161_54 e = .matched ↔ confirmed check_3cb1c0258161_54 e :=
  matched_iff check_3cb1c0258161_54 e
example : tests check_3cb1c0258161_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
