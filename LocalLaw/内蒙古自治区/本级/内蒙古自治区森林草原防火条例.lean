import Std

/- 《内蒙古自治区森林草原防火条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区森林草原防火条例»

/- 原文
第十一条　森林草原防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林草原防火联防机制，确定联防区域，建立联防组织和联防制度，实现信息共享。
-/

/- 跨行政区域森林草原防火行政联防。涉及两个以上行政区域时，有关地方人民政府应建立联防机制 -/
def jointPreventionComplete (areas : Nat)
    (mechanism region organization rules informationSharing : Bool) : Bool :=
  if 2 ≤ areas then
    mechanism && region && organization && rules && informationSharing
  else true

theorem twoAreasRequireSharing (mechanism region organization rules : Bool) :
    jointPreventionComplete 2 mechanism region organization rules false = false := by
  simp [jointPreventionComplete]

example : jointPreventionComplete 2 true true true true true = true := by decide
example : jointPreventionComplete 2 true true true false true = false := by decide
example : jointPreventionComplete 1 false false false false false = true := by decide

/- 原文
第三十条　防火期内，各级人民政府森林草原防火指挥机构应当实行二十四小时值班制度，保证信息畅通。
-/

/- 防火期各级人民政府森林草原防火指挥机构值班。防火期内实行二十四小时值班并保证信息畅通 -/
def dutyCoverageComplete (inSeason fullDayCoverage informationFlow : Bool) : Bool :=
  !inSeason || (fullDayCoverage && informationFlow)

theorem coverageAloneInsufficient :
    dutyCoverageComplete true true false = false := rfl

example : dutyCoverageComplete true true true = true := rfl
example : dutyCoverageComplete true false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区森林草原防火条例»
