import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十六条（节选）　利息补贴的范围、条件、标准以及方式由市住房公积金管理委员会拟订，
明示承办与办理环节
-/
def check_545467a8a381_26 : Rule :=
  ⟨"利息补贴的范围、条件、标准以及方式", false, .committee, "市住房公积金管理委员会", .drafting, "拟订"⟩
theorem rule_545467a8a381_26 (e : Evidence) :
    review check_545467a8a381_26 e = .matched ↔ confirmed check_545467a8a381_26 e :=
  matched_iff check_545467a8a381_26 e
example : tests check_545467a8a381_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
