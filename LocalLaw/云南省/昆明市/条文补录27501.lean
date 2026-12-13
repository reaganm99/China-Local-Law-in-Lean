import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六十二条（节选）　由消防救援机构决定
原句承办机关与指定办理环节
-/
def check_30b2145e9465_62 : Rule :=
  ⟨"", false, .agency, "消防救援机构", .decision, "决定"⟩
theorem rule_30b2145e9465_62 (e : Evidence) :
    review check_30b2145e9465_62 e = .matched ↔ confirmed check_30b2145e9465_62 e :=
  matched_iff check_30b2145e9465_62 e
example : tests check_30b2145e9465_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
