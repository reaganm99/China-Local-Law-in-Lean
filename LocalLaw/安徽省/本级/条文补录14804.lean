import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二十八条（节选）　进行胎儿性别鉴定两次以上的或者以营利为目的进行胎儿性别鉴定的，并由原发证机关撤销相应的母婴保健技术执业资格或者医师执业证书。
明示承办与办理环节
-/
def check_69b69d4a2061_28 : Rule :=
  ⟨"进行胎儿性别鉴定两次以上的或者以营利为目的进行胎儿性别鉴定的，并", false, .body, "原发证机关", .response, "撤销相应的母婴保健技术执业资格或者医师执业证书"⟩
theorem rule_69b69d4a2061_28 (e : Evidence) :
    review check_69b69d4a2061_28 e = .matched ↔ confirmed check_69b69d4a2061_28 e :=
  matched_iff check_69b69d4a2061_28 e
example : tests check_69b69d4a2061_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
