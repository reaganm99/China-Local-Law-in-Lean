import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十一条（节选）　由城市管理部门责令改正
原句承办机关与指定办理环节
-/
def check_936d43f730bf_41 : Rule :=
  ⟨"", false, .department, "城市管理部门", .order, "责令改正"⟩
theorem rule_936d43f730bf_41 (e : Evidence) :
    review check_936d43f730bf_41 e = .matched ↔ confirmed check_936d43f730bf_41 e :=
  matched_iff check_936d43f730bf_41 e
example : tests check_936d43f730bf_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
