import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广西壮族自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5c713e12fab
原文节选
第十八条（节选）　由设区的市人民政府防汛指挥机构制定
原句承办机关与指定办理环节
-/
def check_a284f41ce930_18 : Rule :=
  ⟨"", false, .agency, "设区的市人民政府防汛指挥机构", .drafting, "制定"⟩
theorem rule_a284f41ce930_18 (e : Evidence) :
    review check_a284f41ce930_18 e = .matched ↔ confirmed check_a284f41ce930_18 e :=
  matched_iff check_a284f41ce930_18 e
example : tests check_a284f41ce930_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
