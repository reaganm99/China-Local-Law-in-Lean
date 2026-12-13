import Std

/- 《潍坊市青州古城保护条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-01-15
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市青州古城保护条例»

/- 原文
第三条　本条例所称青州古城的范围是青州历史文化名城保护规划确定的古城保护范围。其中，东关历史文化街区、北关历史文化街区和东至云门山南路、南至凤凰山西路、西至玲珑山南路、北至南阳河的围合区域为重点保护区域。
-/

/- 古城保护范围和重点保护区域。古城范围以保护规划为准，两个历史文化街区和四至围合区属于重点保护区域。 -/
def ancientCityArea (inProtectionPlan : Bool) : Bool := inProtectionPlan

def keyProtectionArea (eastDistrict northDistrict boundedArea : Bool) : Bool :=
  eastDistrict || northDistrict || boundedArea

theorem eastDistrictProtected (northDistrict boundedArea : Bool) :
    keyProtectionArea true northDistrict boundedArea = true := rfl

example : keyProtectionArea false false true = true := by decide
example : keyProtectionArea false false false = false := by decide

/- 原文
第十七条　重点保护区域内的民居由所有权人或者实际使用人承担维护、修缮责任。所有权人可以与实际使用人或者管理人约定保护责任，但不得以此为由免除各自的保护责任。
实际使用人应当合法、安全使用具有历史文化价值的民居，并配合所有权人对具有历史文化价值的民居进行安全检查和修缮。
-/

/- 重点保护区域内民居的维护与修缮。所有权人或者实际使用人承担维护、修缮责任，约定不免除各自责任。实际使用人还须合法、安全使用有历史文化价值的民居并配合检查和修缮。 -/
def maintenanceDuty (inKeyArea hasExistingDuty _hasAgreement : Bool) : Bool :=
  inKeyArea && hasExistingDuty

def useAndCooperationDuty (inKeyArea historicalValue actualUser : Bool) : Bool :=
  inKeyArea && historicalValue && actualUser

theorem agreementPreservesDuty (inKeyArea hasExistingDuty : Bool) :
    maintenanceDuty inKeyArea hasExistingDuty true =
      maintenanceDuty inKeyArea hasExistingDuty false := rfl

example : maintenanceDuty true true true = true := by decide
example : useAndCooperationDuty true true false = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市青州古城保护条例»
