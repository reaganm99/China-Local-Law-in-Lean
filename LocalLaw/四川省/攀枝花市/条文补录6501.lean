import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第三十一条（节选）　违反本条例第二十四条规定，擅自占用或者临时占用城市绿地超过批准期限的，由城市绿化主管部门责令限期归还、恢复原状，
明示承办与办理环节
-/
def check_7d6264079e64_31 : Rule :=
  ⟨"违反本条例第二十四条规定，擅自占用或者临时占用城市绿地超过批准期限的，", false, .department, "城市绿化主管部门", .order, "责令限期归还、恢复原状"⟩
theorem rule_7d6264079e64_31 (e : Evidence) :
    review check_7d6264079e64_31 e = .matched ↔ confirmed check_7d6264079e64_31 e :=
  matched_iff check_7d6264079e64_31 e
example : tests check_7d6264079e64_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
