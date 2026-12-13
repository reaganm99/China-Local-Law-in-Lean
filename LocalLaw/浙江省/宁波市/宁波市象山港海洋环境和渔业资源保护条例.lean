import Std

/- 《宁波市象山港海洋环境和渔业资源保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2005-05-12
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例»

/- 原文
第二十七条　可能对象山港海洋环境造成较大影响的项目，建设单位应当在报批建设项目环境影响评价文件前举行论证会、听证会，征求有关单位、专家和公众的意见。建设单位报批的环境影响评价文件，应当附具对听证意见采纳或者不采纳的说明。
-/

/- 可能造成较大海洋环境影响的项目。报批前举行论证会和听证会，并征求有关单位、专家和公众意见；报批文件附具听证意见采纳情况说明 -/
def environmentalFilingCompliance (possibleMajorImpact deliberationBeforeFiling hearingBeforeFiling
    contactedUnits consultedExperts consultedPublic explainedHearingResponses : Bool) : Bool :=
  !possibleMajorImpact ||
    (deliberationBeforeFiling && hearingBeforeFiling && contactedUnits &&
      consultedExperts && consultedPublic && explainedHearingResponses)

theorem filingRequiresHearingResponse (explainedHearingResponses : Bool) :
    environmentalFilingCompliance true true true true true true explainedHearingResponses =
      explainedHearingResponses := by
  rfl

example : environmentalFilingCompliance true true true true true true true = true := by decide
example : environmentalFilingCompliance true true true true true false true = false := by decide

/- 原文
第二十九条　沿象山港县（市）、区人民政府应当加强对下列区域的保护：
（一）西沪港、鸿屿双山港、西店、鲒埼、瞻岐、横里等养殖区；
（二）万礁东、小狮子口、南沙、铜山、白石山等准养区；
（三）白石山列岛鱼类繁殖区；
（四）铁港、黄墩港的菲律宾蛤子贝类苗种区。
-/

/- 沿象山港地方政府对列举区域的保护。本条列出养殖区、准养区、白石山列岛鱼类繁殖区和铁港、黄墩港的菲律宾蛤子贝类苗种区；由沿象山港县市区政府加强保护 -/
inductive ListedProtectionArea where
  | cultivationArea
  | approvedCultivationArea
  | baishishanFishBreedingArea
  | tiegangOrHuangdungangClamSeedArea
  | outsideListedCategories

def enhancedProtectionRequired (localGovernmentAlongHarbor : Bool)
    (area : ListedProtectionArea) : Bool :=
  localGovernmentAlongHarbor &&
    match area with
    | .cultivationArea | .approvedCultivationArea | .baishishanFishBreedingArea
    | .tiegangOrHuangdungangClamSeedArea => true
    | .outsideListedCategories => false

theorem approvedCultivationProtectionByLocalGovernment (localGovernmentAlongHarbor : Bool) :
    enhancedProtectionRequired localGovernmentAlongHarbor .approvedCultivationArea =
      localGovernmentAlongHarbor := by
  cases localGovernmentAlongHarbor <;> rfl

example : enhancedProtectionRequired true .tiegangOrHuangdungangClamSeedArea = true := by decide
example : enhancedProtectionRequired true .outsideListedCategories = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例»


/- 《宁波市象山港海洋环境和渔业资源保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2005-05-12
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例».Extra22

/- 原文
第二十二条　禁止向象山港排放油类、酸液、碱液、剧毒废液、含重金属废水、含病原体的医疗废水和高、中水平放射性废水。
严格控制向象山港排放低水平放射性废水，确需排放的，应当严格执行国家辐射防护规定。
-/

/- 象山港排放管制。禁止明列物质排放，低水平放射性废水严格控制、确需时须严格符合国家辐射防护规定。 -/
inductive XiangshanDischarge where
  | listedProhibitedWaste | lowLevelRadioactiveWastewater | other
def xiangshanDischargeCompliance (intoHarbor : Bool) (kind : XiangshanDischarge)
    (necessary nationalProtectionCompliant : Bool) : Bool :=
  !intoHarbor || match kind with
  | .listedProhibitedWaste => false
  | .lowLevelRadioactiveWastewater => necessary && nationalProtectionCompliant
  | .other => true
theorem lowLevelDischargeConditions (necessary nationalProtectionCompliant : Bool) :
    xiangshanDischargeCompliance true .lowLevelRadioactiveWastewater necessary nationalProtectionCompliant = true ↔
    necessary = true ∧ nationalProtectionCompliant = true := by simp [xiangshanDischargeCompliance, Bool.and_eq_true]
example : xiangshanDischargeCompliance true .lowLevelRadioactiveWastewater true true = true := by decide
example : xiangshanDischargeCompliance true .listedProhibitedWaste true true = false := by decide

/- 原文
第五十一条　本条例所称的横山至西泽连线是指下列两点连线：西泽（东经121°50′08″，北纬29°37′00\"）；横山（东经121°47′54″，北纬29°40′05\"）。
-/

/- 二点连线定义。连线端点为所示西泽和横山，记录东经北纬的度分秒。 -/
structure MarineCoordinate where
  east : Nat × Nat × Nat
  north : Nat × Nat × Nat
  deriving DecidableEq
def xizeCoordinate : MarineCoordinate := ⟨(121, 50, 8), (29, 37, 0)⟩
def hengshanCoordinate : MarineCoordinate := ⟨(121, 47, 54), (29, 40, 5)⟩
def xiangshanLine : MarineCoordinate × MarineCoordinate := (xizeCoordinate, hengshanCoordinate)
theorem xiangshanLineUsesBothEndpoints :
    xiangshanLine.1 = xizeCoordinate ∧ xiangshanLine.2 = hengshanCoordinate := by decide
example : xiangshanLine.2.north = (29, 40, 5) := by decide
example : xiangshanLine.2 ≠ xizeCoordinate := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例».Extra22
