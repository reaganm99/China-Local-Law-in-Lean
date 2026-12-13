import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十七条（节选）　没有所有权人或者使用权人的，由村民委员会负责。
明示承办与办理环节
-/
def check_bc7c48a1e45f_27 : Rule :=
  ⟨"没有所有权人或者使用权人的，", false, .committee, "村民委员会", .operation, "负责"⟩
theorem rule_bc7c48a1e45f_27 (e : Evidence) :
    review check_bc7c48a1e45f_27 e = .matched ↔ confirmed check_bc7c48a1e45f_27 e :=
  matched_iff check_bc7c48a1e45f_27 e
example : tests check_bc7c48a1e45f_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
