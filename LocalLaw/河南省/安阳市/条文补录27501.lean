import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十九条（节选）　由卫生健康主管部门责令限期改正
原句承办机关与指定办理环节
-/
def check_2d399d8d95c9_29 : Rule :=
  ⟨"", false, .department, "卫生健康主管部门", .order, "责令限期改正"⟩
theorem rule_2d399d8d95c9_29 (e : Evidence) :
    review check_2d399d8d95c9_29 e = .matched ↔ confirmed check_2d399d8d95c9_29 e :=
  matched_iff check_2d399d8d95c9_29 e
example : tests check_2d399d8d95c9_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
