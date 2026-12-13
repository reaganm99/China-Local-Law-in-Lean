import Std

/- 《运城市电动自行车管理条例》
运城市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
-/

namespace LocalLaw.«山西省».«运城市».«运城市电动自行车管理条例»

/- 原文
第十七条　本条例施行前购置的符合强制性国家标准的电动自行车，自本条例施行之日起三个月内，电动自行车所有人应当向公安机关交通管理部门申请登记。
本条例施行前购置的不符合强制性国家标准的电动自行车，其所有人应当自本条例施行之日起三个月内，向公安机关交通管理部门申请办理临时登记，由公安机关交通管理部门发放临时号牌，实行限期退出，过渡期届满不得上道路行驶。具体过渡时限由市人民政府规定。
-/

/- 施行前购置车辆在施行日起三个月内的登记申请。施行前购置的车辆按是否符合强制性国家标准区分登记类型，两类申请均须在施行日起三个月内提出。 -/
inductive RegistrationType where
  | regular | temporary

def priorPurchaseRegistration (purchasedBeforeEffectiveDate withinThreeMonthWindow meetsMandatoryStandards : Bool) :
    Option RegistrationType :=
  if purchasedBeforeEffectiveDate && withinThreeMonthWindow then
    if meetsMandatoryStandards then some .regular else some .temporary
  else
    none

theorem registrationTypeForPriorPurchase (compliant : Bool) :
    priorPurchaseRegistration true true compliant =
      (if compliant then some .regular else some .temporary) := by
  rfl

example : priorPurchaseRegistration true true false = some .temporary := rfl
example : priorPurchaseRegistration true true true = some .regular := rfl
example : priorPurchaseRegistration false true true = none := rfl
example : priorPurchaseRegistration true false false = none := rfl

/- 原文
第三十一条　违反本条例规定，情节轻微未影响道路安全通行的，公安机关交通管理部门应当对当事人进行教育，指出违法行为，给予口头警告后放行。
-/

/- 公安机关交通管理部门适用教育、指出违法行为、口头警告后放行的条件。违反本条例、情节轻微且未影响道路安全通行时，依法适用该处置。 -/
def warningAndReleaseApplies (violatesOrdinance minor affectsSafeTraffic : Bool) : Bool :=
  violatesOrdinance && minor && !affectsSafeTraffic

theorem trafficImpactExcludesWarningAndRelease :
    warningAndReleaseApplies true true true = false := by
  rfl

example : warningAndReleaseApplies true true false = true := rfl
example : warningAndReleaseApplies true false false = false := rfl
example : warningAndReleaseApplies false true false = false := rfl

end LocalLaw.«山西省».«运城市».«运城市电动自行车管理条例»
