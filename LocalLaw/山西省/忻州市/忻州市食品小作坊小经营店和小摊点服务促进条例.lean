import Std

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市食品小作坊小经营店和小摊点服务促进条例»

/- 原文
第九条　食品小摊点应当在城市人民政府规定的地点和时段内从事经营活动，不得影响道路通畅、交通安全和居民日常生活，遵守市容环境管理、环保等相关规定，及时清理场地，保持环境整洁、卫生。
-/

/- 食品小摊点经营的地点与时段。以经营地点与经营时段均在城市人民政府规定范围内为真。 -/
def stallPlaceAndHoursMet (prescribedPlace prescribedHours : Bool) : Bool :=
  prescribedPlace && prescribedHours

theorem outsidePrescribedHoursFails (prescribedPlace : Bool) :
    stallPlaceAndHoursMet prescribedPlace false = false := by
  cases prescribedPlace <;> decide

example : stallPlaceAndHoursMet true true = true := by decide
example : stallPlaceAndHoursMet true false = false := by decide

/- 原文
第十九条　对于符合法律规定情形，可以依法不予行政处罚的行为，可以采取指导、建议、提醒、规劝、约谈等非强制方式及时纠正，引导行政相对人自觉守法、规范经营。
-/

/- 以非强制方式纠正可以依法不予行政处罚的行为。以符合法律规定情形且可以依法不予行政处罚为适用前提。 -/
def nonCoerciveCorrectionConditions (statutoryCircumstances lawfulNonPenalty : Bool) : Bool :=
  statutoryCircumstances && lawfulNonPenalty

theorem nonCoerciveCorrectionNeedsLawfulNonPenalty (statutoryCircumstances : Bool) :
    nonCoerciveCorrectionConditions statutoryCircumstances false = false := by
  cases statutoryCircumstances <;> decide

example : nonCoerciveCorrectionConditions true true = true := by decide
example : nonCoerciveCorrectionConditions true false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市食品小作坊小经营店和小摊点服务促进条例»
