import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十四条（节选）　村（社区）居家养老服务照料中心由村（居）民委员会负责运营管理，
明示承办与办理环节
-/
def check_173307afd12c_24 : Rule :=
  ⟨"村（社区）居家养老服务照料中心", false, .committee, "村（居）民委员会", .operation, "负责运营管理"⟩
theorem rule_173307afd12c_24 (e : Evidence) :
    review check_173307afd12c_24 e = .matched ↔ confirmed check_173307afd12c_24 e :=
  matched_iff check_173307afd12c_24 e
example : tests check_173307afd12c_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
