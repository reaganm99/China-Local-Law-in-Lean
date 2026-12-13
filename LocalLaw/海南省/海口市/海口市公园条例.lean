import Std

/-!
《海口市公园条例》 · 2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a

第13条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

模型以整厘米计距离。布尔参数分别表示出入口是否属于综合公园或专类公园、拟设置物是否为商业服务设施或摊点。
-/

namespace LocalLaw.«海南省».«海口市».«公园»

/- 原文 · 第十三条（全文）
第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。
-/
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide

end LocalLaw.«海南省».«海口市».«公园»


/- 《海口市公园条例》
海口市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-06-11
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
-/

namespace LocalLaw.«海南省».«海口市».«海口市公园条例».Extra21

/- 原文
第二十一条　滨海、滨江、滨河公园应当具有完善的安全防护设施，园内建筑和服务设施应当符合防御台风、海浪冲击以及防洪、防涝的要求。
-/

/- 滨海滨江滨河公园依法防灾的管理义务。滨海或沿江河公园须具有完善防护设施，建筑和服务设施应符合防台风海浪防洪防涝要求 -/
def coastalAndRiverParkSafetyObligation (coastalPark riverbankPark adequateSafetyProvision disasterSafetyCompliance : Bool) : Bool :=
  (coastalPark || riverbankPark) && adequateSafetyProvision && disasterSafetyCompliance

theorem coastalAndRiverParkSafetyObligationBoundary :
    coastalAndRiverParkSafetyObligation true true true true = true ∧ coastalAndRiverParkSafetyObligation true true true false = false := by decide

example : coastalAndRiverParkSafetyObligation true true true true = true := by decide
example : coastalAndRiverParkSafetyObligation true true true false = false := by decide

/- 原文
第三十条　公园管理机构（单位）应当加强与动植物检验检疫机构的协作，做好外来有害植物、动物的防治工作。
-/

/- 公园管理机构的协作责任。管理机构与动植物检验检疫机构协作开展外来有害动植物防治 -/
def parkAndQuarantineAgencyCoordination (parkManagementBody plantAnimalQuarantinePartner invasiveSpeciesPrevention : Bool) : Bool :=
  parkManagementBody && plantAnimalQuarantinePartner && invasiveSpeciesPrevention

theorem parkAndQuarantineAgencyCoordinationBoundary :
    parkAndQuarantineAgencyCoordination true true true = true ∧ parkAndQuarantineAgencyCoordination true true false = false := by decide

example : parkAndQuarantineAgencyCoordination true true true = true := by decide
example : parkAndQuarantineAgencyCoordination true true false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市公园条例».Extra21
