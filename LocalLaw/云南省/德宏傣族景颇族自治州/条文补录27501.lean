import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二十一条（节选）　由县（市）人民政府农业农村部门责令限期改正
原句承办机关与指定办理环节
-/
def check_a0f84fdbd3e2_21 : Rule :=
  ⟨"", false, .department, "县（市）人民政府农业农村部门", .order, "责令限期改正"⟩
theorem rule_a0f84fdbd3e2_21 (e : Evidence) :
    review check_a0f84fdbd3e2_21 e = .matched ↔ confirmed check_a0f84fdbd3e2_21 e :=
  matched_iff check_a0f84fdbd3e2_21 e
example : tests check_a0f84fdbd3e2_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
