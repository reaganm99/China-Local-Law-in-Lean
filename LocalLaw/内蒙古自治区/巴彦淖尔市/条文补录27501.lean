import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第九条（节选）　由常务委员会主任会议审定
原句承办机关与指定办理环节
-/
def check_d40e41838301_9 : Rule :=
  ⟨"", false, .meeting, "常务委员会主任会议", .approval, "审定"⟩
theorem rule_d40e41838301_9 (e : Evidence) :
    review check_d40e41838301_9 e = .matched ↔ confirmed check_d40e41838301_9 e :=
  matched_iff check_d40e41838301_9 e
example : tests check_d40e41838301_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
