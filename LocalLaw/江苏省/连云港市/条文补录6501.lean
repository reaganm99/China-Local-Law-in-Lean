import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第四十一条（节选）　本条例实施细则由市人民政府制定。
明示承办与办理环节
-/
def check_a6b684cc7f61_41 : Rule :=
  ⟨"本条例实施细则", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_a6b684cc7f61_41 (e : Evidence) :
    review check_a6b684cc7f61_41 e = .matched ↔ confirmed check_a6b684cc7f61_41 e :=
  matched_iff check_a6b684cc7f61_41 e
example : tests check_a6b684cc7f61_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
