import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十一条（节选）　二次供水设施的设计、施工、监理应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_294fc514050a_11 : Rule :=
  ⟨"二次供水设施的设计、施工、监理应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_294fc514050a_11 (e : Evidence) :
    review check_294fc514050a_11 e = .matched ↔ confirmed check_294fc514050a_11 e :=
  matched_iff check_294fc514050a_11 e
example : tests check_294fc514050a_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
