import Std

/-
《北京市生活饮用水卫生监督管理条例》 · 1997年4月16日通过，1997年7月1日起施行，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
-/

namespace LocalLaw.«北京市».«生活饮用水卫生监督管理»

/- 原文
第八条　供水设施的规划、设计和安装，应当符合卫生要求。

　　新建、扩建、改建供水设施工程的选址、设计审查和竣工验收，必须有卫生计生行政部门参加。
-/

-- 限于新建、扩建、改建供水设施工程。
-- 三个参数分别表示卫生计生行政部门是否参加相应环节。
@[reducible]
def departmentParticipated (siteSelection designReview finalAcceptance : Bool) : Prop :=
  siteSelection = true ∧ designReview = true ∧ finalAcceptance = true

theorem participationRequiresFinalAcceptance {siteSelection designReview finalAcceptance : Bool}
    (h : departmentParticipated siteSelection designReview finalAcceptance) :
    finalAcceptance = true :=
  h.2.2

example : departmentParticipated true true true := by decide
example : ¬ departmentParticipated true true false := by decide
example : ¬ departmentParticipated false true true := by decide
example : ¬ departmentParticipated true false true := by decide

end LocalLaw.«北京市».«生活饮用水卫生监督管理»


/- 《北京市生活饮用水卫生监督管理条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f009362fd5
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
-/

namespace LocalLaw.«北京市».«本级».«北京市生活饮用水卫生监督管理条例».Extra9

/- 原文
第九条　供水设施的产权单位或其委托的单位是供水设施管理责任单位，负责供水设施的日常卫生管理。
-/

/- 供水设施日常卫生管理主体。产权单位或产权单位所委托的单位负责 -/
def waterFacilitySanitationResponsibleEntity (drinkingWaterSupplyFacility ownerEntity authorizedByOwner : Bool) : Bool :=
  drinkingWaterSupplyFacility && (ownerEntity || authorizedByOwner)

theorem waterFacilitySanitationResponsibleEntityBoundary :
    waterFacilitySanitationResponsibleEntity true true true = true ∧ waterFacilitySanitationResponsibleEntity false true true = false := by decide

example : waterFacilitySanitationResponsibleEntity true true true = true := by decide
example : waterFacilitySanitationResponsibleEntity false true true = false := by decide

/- 原文
第二十七条　本条例用语含义如下：
集中式供水：由水源集中取水，经统一净化处理和消毒后，由输水管网送至用户的供水方式。
二次供水：将来自集中式供水的管道水另行加压、贮存，再送至用户的供水方式。
农村分散式供水：包括农村手压机井、大口井及山泉等供水方式。
供水设备及用品：指在饮用水供水过程中与饮用水直接接触的设备及各种管材、管件、防护涂料、净水剂、除垢剂、水质处理器等材料、化学物质及用具。
-/

/- 集中式、二次、农村分散式供水及直接接触用品。二次供水是集中式供水管道水另行加压、贮存再送给用户；集中式供水从水源集中取水、统一处理后经管网供给，农村分散式包括条示供水方式；供水设备及用品须与饮用水直接接触 -/
def secondaryWaterSupply (pipedCentralSupply separatelyPressurized stored delivered : Bool) : Bool :=
  pipedCentralSupply && separatelyPressurized && stored && delivered

def centralizedWaterSupply (centralIntake unifiedTreatment pipedToUsers : Bool) : Bool :=
  centralIntake && unifiedTreatment && pipedToUsers

def ruralDispersedSupply (ruralArea listedDecentralizedMethod : Bool) : Bool :=
  ruralArea && listedDecentralizedMethod

def suppliesInDirectWaterContact (duringDrinkingWaterSupply directContact : Bool) : Bool :=
  duringDrinkingWaterSupply && directContact

theorem secondaryWaterSupplyConjunctiveConditions :
    secondaryWaterSupply true true true true = true ∧
    secondaryWaterSupply true true false true = false ∧
    secondaryWaterSupply true false true true = false := by decide

example : centralizedWaterSupply true true true = true := by decide
example : suppliesInDirectWaterContact true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市生活饮用水卫生监督管理条例».Extra9
