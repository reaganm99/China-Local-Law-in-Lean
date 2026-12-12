import Std

/- 《宿迁市城市管线管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市城市管线管理条例»

/- 原文
第十五条　已建设综合管廊的区域，规划入廊的各类管线应当按照相关技术标准全部入廊，综合管廊以外区域不得建设已规划入廊的管线。
-/

/- 已建综合管廊区域内规划入廊的管线。已建综合管廊区域的规划入廊管线须按标准全部入廊，禁止在廊外建设。 -/
def corridorPlacementAllowed (corridorBuilt plannedForCorridor fullyInside
    meetsStandards constructionOutside : Bool) : Bool :=
  !(corridorBuilt && plannedForCorridor) ||
    (fullyInside && meetsStandards && !constructionOutside)

theorem plannedPipelineMustEnterCorridor (inside standards outside : Bool) :
    corridorPlacementAllowed true true inside standards outside =
      (inside && standards && !outside) := by
  rfl

example : corridorPlacementAllowed true true true true false = true := by decide
example : corridorPlacementAllowed true true true true true = false := by decide

/- 原文
第二十一条　依附城市道路、轨道交通等建设的管线，应当与主体工程同步规划、同步设计、同步建设、同步验收。
不能同步敷设的，经住房和城乡建设、交通运输等主管部门同意后，可以暂缓敷设，但应当按照规划要求预留管位，路口应当预留管线过路通道。
-/

/- 依附城市道路、轨道交通等建设的管线暂缓敷设。不能同步敷设且获主管部门同意的，可以暂缓，但应按规划预留管位，并在路口预留过路通道。 -/
def deferredLayingAllowed (cannotLayTogether authorityConsent reservedPosition
    intersection reservedCrossing : Bool) : Bool :=
  cannotLayTogether && authorityConsent && reservedPosition &&
    (!intersection || reservedCrossing)

theorem deferredLayingAtIntersectionRequiresReservations
    (position crossing : Bool) :
    deferredLayingAllowed true true position true crossing =
      (position && crossing) := by
  cases position <;> cases crossing <;> decide

example : deferredLayingAllowed true true true true true = true := by decide
example : deferredLayingAllowed true true true true false = false := by decide
example : deferredLayingAllowed true true true false false = true := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市城市管线管理条例»
