import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十三条（节选）　由自然资源主管部门登记造册
原句承办机关与指定办理环节
-/
def check_7ff6ed31e8b0_23 : Rule :=
  ⟨"", false, .department, "自然资源主管部门", .operation, "登记造册"⟩
theorem rule_7ff6ed31e8b0_23 (e : Evidence) :
    review check_7ff6ed31e8b0_23 e = .matched ↔ confirmed check_7ff6ed31e8b0_23 e :=
  matched_iff check_7ff6ed31e8b0_23 e
example : tests check_7ff6ed31e8b0_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
