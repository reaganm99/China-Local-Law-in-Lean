import Std

/- 《浙江省消防条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
-/

namespace LocalLaw.«浙江省».«本级».«浙江省消防条例»

/- 原文
第十五条　从事家庭生产加工、农家乐、民宿等生产经营活动的，应当落实防火分隔、安全疏散等消防安全措施，配备必要的消防设施、器材，做好消防安全工作；农家乐、民宿的消防安全具体要求，由省人民政府另行制定。
有固定生产经营场所且具有一定规模的个体工商户，应当履行消防法规定的单位消防安全职责。
-/

/- 固定生产经营场所的个体工商户。具备固定生产经营场所且达到一定规模的个体工商户，应履行消防法规定的单位消防安全职责。 -/
def triggersUnitDuties (individualBusiness fixedPremises sufficientScale : Bool) : Bool :=
  individualBusiness && fixedPremises && sufficientScale

theorem scaleIsRequiredForUnitDuties (individualBusiness fixedPremises : Bool) :
    triggersUnitDuties individualBusiness fixedPremises false = false := by
  simp [triggersUnitDuties]

example : triggersUnitDuties true true true = true := by decide
example : triggersUnitDuties true false true = false := by decide
example : triggersUnitDuties false true true = false := by decide

/- 原文
第四十四条　每年11月为全省消防安全宣传月，11月9日为全省消防日。在消防安全宣传月、消防日，各级人民政府应当集中开展消防安全宣传教育活动。
-/

/- 各级人民政府集中开展消防安全宣传教育活动的日期。以有效公历日期为输入，每年十一月为宣传月，十一月九日同时为消防日。各级人民政府在宣传月和消防日集中开展消防安全宣传教育活动。 -/
def isFireSafetyMonth (month : Nat) : Bool := month == 11

def isFireSafetyDay (month day : Nat) : Bool := isFireSafetyMonth month && day == 9

def requiresPublicEducation (isPeopleGovernment : Bool) (month day : Nat) : Bool :=
  isPeopleGovernment && (isFireSafetyMonth month || isFireSafetyDay month day)

theorem fireSafetyDayFallsWithinCampaign (month day : Nat)
    (h : isFireSafetyDay month day = true) : requiresPublicEducation true month day = true := by
  simp [requiresPublicEducation, h]

example : requiresPublicEducation true 11 1 = true := by decide
example : requiresPublicEducation true 11 9 = true := by decide
example : requiresPublicEducation true 12 9 = false := by decide
example : requiresPublicEducation false 11 9 = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省消防条例»
