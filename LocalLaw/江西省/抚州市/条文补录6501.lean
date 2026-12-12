import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十九条（节选）　暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议再次审议。
明示承办与办理环节
-/
def check_69034bfeb53f_39 : Rule :=
  ⟨"暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议再次审议"⟩
theorem rule_69034bfeb53f_39 (e : Evidence) :
    review check_69034bfeb53f_39 e = .matched ↔ confirmed check_69034bfeb53f_39 e :=
  matched_iff check_69034bfeb53f_39 e
example : tests check_69034bfeb53f_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
