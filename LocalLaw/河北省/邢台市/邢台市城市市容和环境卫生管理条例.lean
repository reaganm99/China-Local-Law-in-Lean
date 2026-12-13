import Std

/- 《邢台市城市市容和环境卫生管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城市市容和环境卫生管理条例»

/- 原文
第二条　本市行政区域内市、县级人民政府所在地的城区城市市容和环境卫生管理活动，适用本条例。
前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。
-/

/- 管理活动的地域适用范围。本市市、县级政府所在地城区的相关管理活动直接适用，其他建制镇城区须经上一级政府决定才可参照执行 -/
inductive SanitationApplicability where
  | direct | mayReference | outsideClause
  deriving DecidableEq

def sanitationApplicability
    (withinCity cityOrCountySeatUrbanArea otherEstablishedTownUrbanArea
     higherGovernmentDecision : Bool) : SanitationApplicability :=
  if !withinCity then .outsideClause
  else if cityOrCountySeatUrbanArea then .direct
  else if otherEstablishedTownUrbanArea && higherGovernmentDecision then .mayReference
  else .outsideClause

theorem townMayReferenceWithDecision :
    sanitationApplicability true false true true = .mayReference := rfl

example : sanitationApplicability true true false false = .direct := rfl
example : sanitationApplicability true false true false ≠ .mayReference := by decide
example : sanitationApplicability false true false true = .outsideClause := rfl

/- 原文
第三十条　占用公共场地的停车泊位应当保持地面硬化铺装平整、完好，标志标线规范、清晰，地面硬化铺装或者标志标线出现缺损、剥落的，其所有权人或者管理人应当及时维护、修整。
-/

/- 公共场地停车泊位维护。占用公共场地的停车泊位，铺装或标志标线出现缺损、剥落时，所有权人或管理人须及时维护、修整 -/
def timelyParkingRepairRequired
    (occupiesPublicSite pavementDamagedOrPeeling markingsDamagedOrPeeling : Bool) : Bool :=
  occupiesPublicSite && (pavementDamagedOrPeeling || markingsDamagedOrPeeling)

theorem publicParkingDamageTriggersRepair (pavement markings : Bool) :
    timelyParkingRepairRequired true pavement markings = (pavement || markings) := by
  simp [timelyParkingRepairRequired]

example : timelyParkingRepairRequired true false true = true := rfl
example : timelyParkingRepairRequired true false false = false := rfl
example : timelyParkingRepairRequired false true false = false := rfl

end LocalLaw.«河北省».«邢台市».«邢台市城市市容和环境卫生管理条例»
