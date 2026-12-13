import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十八条（节选）　由市人民政府批准授予
原句承办机关与指定办理环节
-/
def check_7f7dfbdd987e_18 : Rule :=
  ⟨"", false, .government, "市人民政府", .approval, "批准授予"⟩
theorem rule_7f7dfbdd987e_18 (e : Evidence) :
    review check_7f7dfbdd987e_18 e = .matched ↔ confirmed check_7f7dfbdd987e_18 e :=
  matched_iff check_7f7dfbdd987e_18 e
example : tests check_7f7dfbdd987e_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
