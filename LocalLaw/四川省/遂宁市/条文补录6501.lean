import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十八条（节选）　违反本条例第二十一条规定，在观音湖保护范围内破坏植被、违法砍伐树木的，由城市管理行政执法部门责令恢复、补种；
明示承办与办理环节
-/
def check_9e0923b58264_28 : Rule :=
  ⟨"违反本条例第二十一条规定，在观音湖保护范围内破坏植被、违法砍伐树木的，", false, .department, "城市管理行政执法部门", .order, "责令恢复、补种"⟩
theorem rule_9e0923b58264_28 (e : Evidence) :
    review check_9e0923b58264_28 e = .matched ↔ confirmed check_9e0923b58264_28 e :=
  matched_iff check_9e0923b58264_28 e
example : tests check_9e0923b58264_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
