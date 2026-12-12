import Std

/- 《浙江省渔港渔业船舶管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
-/

namespace LocalLaw.«浙江省».«本级».«浙江省渔港渔业船舶管理条例»

/- 原文
第七条　全省渔港布局规划和渔港建设规划的编制应当有利于渔业产业结构的调整和渔港经济的发展，符合海洋功能区划、城市总体规划、土地利用总体规划和防洪规划等相关规划，并与港口总体规划相衔接。
-/

/- 渔港规划的编制。编制规划须有利于产业结构调整和渔港经济发展，符合所列相关规划并与港口总体规划衔接。 -/
def fishingPortPlanningConditions
    (supportsRestructuring supportsDevelopment marine urban land flood portLink : Bool) : Bool :=
  supportsRestructuring && supportsDevelopment && marine && urban && land && flood && portLink
theorem portPlanLinkRequired (portLink : Bool) :
    fishingPortPlanningConditions true true true true true true portLink = portLink := by
  cases portLink <;> rfl

example : fishingPortPlanningConditions true true true true true true true = true := by decide
example : fishingPortPlanningConditions true true true true true true false = false := by decide

/- 原文
第十条　渔港建设实行谁投资谁受益的原则。渔港建设的投资者可以对渔港享有使用权和经营权。
渔港建设新增的土地，可以经县级以上人民政府登记发证后，由投资者享有使用权，用于开发经营。
-/

/- 渔港建设新增土地。投资者对渔港建设新增土地的使用权以县级以上人民政府登记发证为条件。 -/
def qualifiesForNewPortLandUse
    (isInvestor newlyAdded atLeastCounty registered certificateIssued : Bool) : Bool :=
  isInvestor && newlyAdded && atLeastCounty && registered && certificateIssued
theorem registrationBelowCountyInsufficient (investor added registered issued : Bool) :
    qualifiesForNewPortLandUse investor added false registered issued = false := by
  simp [qualifiesForNewPortLandUse]

example : qualifiesForNewPortLandUse true true true true true = true := by decide
example : qualifiesForNewPortLandUse true true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省渔港渔业船舶管理条例»
