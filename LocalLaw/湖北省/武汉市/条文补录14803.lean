import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十九条（节选）　人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构、行政机关化解纠纷，向当事人收取费用或者以其他名义收取报酬的，由主管部门依法责令退还，
明示承办与办理环节
-/
def check_a15f76180be2_49 : Rule :=
  ⟨"人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构、行政机关化解纠纷，向当事人收取费用或者以其他名义收取报酬的，", false, .department, "主管部门", .order, "依法责令退还"⟩
theorem rule_a15f76180be2_49 (e : Evidence) :
    review check_a15f76180be2_49 e = .matched ↔ confirmed check_a15f76180be2_49 e :=
  matched_iff check_a15f76180be2_49 e
example : tests check_a15f76180be2_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
