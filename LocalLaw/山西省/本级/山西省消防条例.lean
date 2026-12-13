import Std

/- 《山西省消防条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-03-26，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
-/

namespace LocalLaw.«山西省».«本级».«山西省消防条例»

/- 原文
第四条　县级以上人民政府按照国家和省确定的标准将消防业务费列入本级财政预算，并保障国家和省确定的消防专项资金。
-/

/- 县级以上人民政府的本级预算与专项资金保障。县级以上人民政府按照国家和省确定的标准把消防业务费列入本级财政预算，并保障国家和省确定的消防专项资金。 -/
def fiscalDutiesMet (operatingCostsBudgetedToStandard specialFundsSecured : Bool) : Bool :=
  operatingCostsBudgetedToStandard && specialFundsSecured

theorem budgetInclusionAloneIsInsufficient :
    fiscalDutiesMet true false = false := by decide

example : fiscalDutiesMet true true = true := by decide
example : fiscalDutiesMet false true = false := by decide

/- 原文
第十九条　公众聚集场所在投入使用、营业前，经建设工程消防设计审查验收主管部门消防验收合格或者备案通过后，建设单位或者使用单位应当向所在地的县级以上人民政府消防救援机构申请消防安全检查。
消防安全检查实行告知承诺管理，申请人可自主选择是否采用告知承诺方式办理。消防救援机构按照申请的方式依法予以办理。
消防救援机构可以根据公众聚集场所的性质、建筑面积、火灾风险程度等因素，开展分类分级消防安全检查。
-/

/- 第二款申请人选择办理方式。申请人可自主选择是否采用告知承诺方式，消防救援机构依申请的方式依法办理。 -/
inductive ApplicationMode where
  | notificationAndCommitment
  | withoutNotificationAndCommitment
  deriving DecidableEq

def followsApplicantChoice (requested handled : ApplicationMode) : Bool :=
  decide (handled = requested)

theorem differentProcessingModesDoNotMatch (requested handled : ApplicationMode)
    (different : handled ≠ requested) : followsApplicantChoice requested handled = false := by
  simp [followsApplicantChoice, different]

example : followsApplicantChoice .withoutNotificationAndCommitment
    .withoutNotificationAndCommitment = true := by decide
example : followsApplicantChoice .withoutNotificationAndCommitment
    .notificationAndCommitment = false := by decide

end LocalLaw.«山西省».«本级».«山西省消防条例»
