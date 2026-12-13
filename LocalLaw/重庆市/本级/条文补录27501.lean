import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第四条（节选）　由市人民政府决定
原句承办机关与指定办理环节
-/
def check_c7cd60342733_4 : Rule :=
  ⟨"", false, .government, "市人民政府", .decision, "决定"⟩
theorem rule_c7cd60342733_4 (e : Evidence) :
    review check_c7cd60342733_4 e = .matched ↔ confirmed check_c7cd60342733_4 e :=
  matched_iff check_c7cd60342733_4 e
example : tests check_c7cd60342733_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
