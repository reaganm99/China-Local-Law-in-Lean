import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第三十三条（节选）　违反本条例第二十五条规定，虽经批准砍伐树木但未按照规定补植的，或者树木移植后一年内未成活且未按照规定补植的，由绿化主管部门责令限期改正，
明示承办与办理环节
-/
def check_e36e2f459f74_33 : Rule :=
  ⟨"违反本条例第二十五条规定，虽经批准砍伐树木但未按照规定补植的，或者树木移植后一年内未成活且未按照规定补植的，", false, .department, "绿化主管部门", .order, "责令限期改正"⟩
theorem rule_e36e2f459f74_33 (e : Evidence) :
    review check_e36e2f459f74_33 e = .matched ↔ confirmed check_e36e2f459f74_33 e :=
  matched_iff check_e36e2f459f74_33 e
example : tests check_e36e2f459f74_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
