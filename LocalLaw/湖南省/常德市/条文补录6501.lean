import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第九条（节选）　业主应当按照合同约定支付物业服务费，逾期不支付的，物业服务企业可以催告业主在合理期限内支付，合理期限届满仍不支付的，可以由物业纠纷调解委员会调解，
可选承办与办理环节
-/
def check_205aa8142ac2_9 : Rule :=
  ⟨"业主应当按照合同约定支付物业服务费，逾期不支付的，物业服务企业可以催告业主在合理期限内支付，合理期限届满仍不支付的，可以", true, .committee, "物业纠纷调解委员会", .response, "调解"⟩
theorem rule_205aa8142ac2_9 (e : Evidence) :
    review check_205aa8142ac2_9 e = .matched ↔ confirmed check_205aa8142ac2_9 e :=
  matched_iff check_205aa8142ac2_9 e
example : tests check_205aa8142ac2_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
