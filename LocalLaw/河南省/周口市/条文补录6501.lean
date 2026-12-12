import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第四十三条（节选）　违反本条例规定的，由城市市容环境卫生行政主管部门责令改正，
明示承办与办理环节
-/
def check_36b59f62c8a6_43 : Rule :=
  ⟨"违反本条例规定的，", false, .department, "城市市容环境卫生行政主管部门", .order, "责令改正"⟩
theorem rule_36b59f62c8a6_43 (e : Evidence) :
    review check_36b59f62c8a6_43 e = .matched ↔ confirmed check_36b59f62c8a6_43 e :=
  matched_iff check_36b59f62c8a6_43 e
example : tests check_36b59f62c8a6_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
