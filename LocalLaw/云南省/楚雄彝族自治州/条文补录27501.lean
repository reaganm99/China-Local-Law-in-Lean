import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十八条（节选）　由元谋县人民政府制定
原句承办机关与指定办理环节
-/
def check_bbf0491bf909_28 : Rule :=
  ⟨"", false, .government, "元谋县人民政府", .drafting, "制定"⟩
theorem rule_bbf0491bf909_28 (e : Evidence) :
    review check_bbf0491bf909_28 e = .matched ↔ confirmed check_bbf0491bf909_28 e :=
  matched_iff check_bbf0491bf909_28 e
example : tests check_bbf0491bf909_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
