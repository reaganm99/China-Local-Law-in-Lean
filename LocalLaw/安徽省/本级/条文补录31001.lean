import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十八条（节选）　由防汛指挥机构组织强行清除
原句承办机关与指定办理环节
-/
def check_e15fc4cfeab0_38 : Rule :=
  ⟨"", false, .agency, "防汛指挥机构", .operation, "组织强行清除"⟩
theorem rule_e15fc4cfeab0_38 (e : Evidence) :
    review check_e15fc4cfeab0_38 e = .matched ↔ confirmed check_e15fc4cfeab0_38 e :=
  matched_iff check_e15fc4cfeab0_38 e
example : tests check_e15fc4cfeab0_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
