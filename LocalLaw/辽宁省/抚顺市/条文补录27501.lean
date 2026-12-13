import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十条（节选）　可以由死者亲属与用遗体单位到县以上民政部门办理手续
原句可选承办机关与办理环节
-/
def check_7540a8dd8169_10 : Rule :=
  ⟨"可以", true, .department, "死者亲属与用遗体单位到县以上民政部门", .operation, "办理手续"⟩
theorem rule_7540a8dd8169_10 (e : Evidence) :
    review check_7540a8dd8169_10 e = .matched ↔ confirmed check_7540a8dd8169_10 e :=
  matched_iff check_7540a8dd8169_10 e
example : tests check_7540a8dd8169_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
