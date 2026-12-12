import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十七条（节选）　房屋交付前的物业服务费，由开发建设单位支付。
明示承办与办理环节
-/
def check_445492ab2ce7_27 : Rule :=
  ⟨"房屋交付前的物业服务费，", false, .unit, "开发建设单位", .response, "支付"⟩
theorem rule_445492ab2ce7_27 (e : Evidence) :
    review check_445492ab2ce7_27 e = .matched ↔ confirmed check_445492ab2ce7_27 e :=
  matched_iff check_445492ab2ce7_27 e
example : tests check_445492ab2ce7_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
