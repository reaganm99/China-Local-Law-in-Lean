import Std

/- 《南阳市城市管理综合执法条例》
南阳市人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市城市管理综合执法条例»

/- 原文
第十二条　城市管理综合执法部门在执法过程中，发现违法行为不属于本部门管辖的，应当依法移送有管辖权的部门，受移送部门无正当理由不得拒绝。
-/

/- 城市管理综合执法案件移送。执法中发现违法行为超出管辖时依法向有管辖权的部门移送，受移送部门无正当理由不得拒绝 -/
def referralRequired (discoveredInEnforcement isViolation withinJurisdiction : Bool) : Bool :=
  discoveredInEnforcement && isViolation && !withinJurisdiction

def refusalProhibited (referred recipientHasJurisdiction validReason : Bool) : Bool :=
  referred && recipientHasJurisdiction && !validReason

theorem transferAndAcceptanceRequired :
    referralRequired true true false = true ∧ refusalProhibited true true false = true := by
  decide

example : referralRequired true true true = false := by decide
example : refusalProhibited true true true = false := by decide

/- 原文
第三十五条　有关行政主管部门发现同级城市管理综合执法部门有违法、不履行法定职责等行为，或者城市管理综合执法部门发现同级行政主管部门有不配合综合执法、不履行法定职责等行为，应当向对方提出书面建议，或者报请同级人民政府、上级行政主管部门依法予以处理。
-/

/- 同级行政主管部门与综合执法部门的监督处理。对所列履职问题，书面建议或报请同级政府、上级行政主管部门处理 -/
def mutualOversightDischarged (qualifyingFinding writtenAdvice reportedToGovernment
    reportedToSuperior : Bool) : Bool :=
  !qualifyingFinding || writtenAdvice || reportedToGovernment || reportedToSuperior

theorem mutualOversightRequiresResponse :
    mutualOversightDischarged true false false false = false := by decide

example : mutualOversightDischarged true true false false = true := by decide
example : mutualOversightDischarged true false true false = true := by decide
example : mutualOversightDischarged true false false true = true := by decide

end LocalLaw.«河南省».«南阳市».«南阳市城市管理综合执法条例»
