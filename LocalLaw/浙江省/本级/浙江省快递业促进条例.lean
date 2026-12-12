import Std

/- 《浙江省快递业促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
-/

namespace LocalLaw.«浙江省».«本级».«浙江省快递业促进条例»

/- 原文
第十六条　邮政管理机构应当建立本行政区域内统一的快递专用电动三轮车的车辆、通行等信息管理系统，并与公安机关交通管理部门、快递经营企业建立信息共享机制，加强对快递专用电动三轮车驾驶人通行安全的管理。
设区的市、县（市）不得禁止符合本条例规定的快递专用电动三轮车在城市道路上通行。但是，设区的市、县（市）公安机关交通管理部门根据道路和交通流量的具体情况，可以在交通高峰时段对快递专用电动三轮车采取特定区域限制通行的措施。
-/

/- 第十六条第二款的高峰时段通行限制。设区的市、县（市）公安机关交通管理部门可以根据道路和交通流量的具体情况，在交通高峰时段采取特定区域限制通行措施 -/
def peakAreaRestrictionAllowed (competentTrafficDepartment basedOnRoadAndFlow
    peakPeriod limitedToSpecificArea : Bool) : Bool :=
  competentTrafficDepartment && basedOnRoadAndFlow && peakPeriod && limitedToSpecificArea

theorem peakAreaRestrictionConditions {department roadAndFlow peak area : Bool}
    (authorized : peakAreaRestrictionAllowed department roadAndFlow peak area = true) :
    department = true ∧ roadAndFlow = true ∧ peak = true ∧ area = true := by
  simpa [peakAreaRestrictionAllowed, Bool.and_eq_true, and_assoc] using authorized

example : peakAreaRestrictionAllowed true true true true = true := by decide
example : peakAreaRestrictionAllowed true true false true = false := by decide
example : peakAreaRestrictionAllowed true true true false = false := by decide

/- 原文
第三十二条　收件人要求或者同意投递到智能快递柜的，可以按照约定向收件人收取费用。但是，投递到公益性智能快递柜或者智能快递柜的场地提供方未收取场地使用费的，不得向收件人收取费用。
-/

/- 第三十二条向收件人收取智能快递柜投递费用。收件人要求或者同意柜投且费用已有约定时，可以按约收费；公益性柜或者场地未收费时禁止向收件人收费 -/
def lockerFeeAllowed (requested consented agreedFee publicBenefitLocker
    venueProviderCharged : Bool) : Bool :=
  (requested || consented) && agreedFee && !publicBenefitLocker && venueProviderCharged

theorem lockerFeeExceptions (requested consented agreedFee publicBenefitLocker
    venueProviderCharged : Bool)
    (exception : publicBenefitLocker = true ∨ venueProviderCharged = false) :
    lockerFeeAllowed requested consented agreedFee publicBenefitLocker venueProviderCharged =
      false := by
  rcases exception with h | h <;> simp [lockerFeeAllowed, h]

example : lockerFeeAllowed false true true false true = true := by decide
example : lockerFeeAllowed false true true true true = false := by decide
example : lockerFeeAllowed true false true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省快递业促进条例»
