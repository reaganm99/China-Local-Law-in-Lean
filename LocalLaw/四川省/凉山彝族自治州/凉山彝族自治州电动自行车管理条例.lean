import Std

/- 《凉山彝族自治州电动自行车管理条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州电动自行车管理条例»

/- 原文
第六条　鼓励单位和个人投诉和举报与电动自行车有关的违法违规行为；有关部门应当向社会公布接受投诉举报的方式，对受理的投诉举报及时调查处理。
-/

/- 投诉举报办理。公众投诉举报受理后，有关部门应当及时调查处理，同时应向社会公布受理方式。 -/
def complaintDutiesMet (channelsPublished accepted timelyHandling : Bool) : Bool :=
  channelsPublished && (!accepted || timelyHandling)

theorem acceptedComplaintNeedsTimelyHandling (channelsPublished : Bool) :
    complaintDutiesMet channelsPublished true false = false := by
  cases channelsPublished <;> decide

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet false false false = false := by decide

/- 原文
第十三条　自治州、县（市）人民政府应当统筹推进非机动车道建设。
新建、改建、扩建城市道路应当结合道路条件、通行需要，按照规范要求同步规划、配套建设非机动车道，完善标志标线和信号灯。
-/

/- 城市道路配套建设。新建、改建、扩建城市道路时，结合道路条件和通行需要，按规范同步规划和配套建设非机动车道，并完善标志标线和信号灯。 -/
def roadProjectLaneDutiesMet
    (coveredUrbanRoadProject plannedToStandard consideringRoadAndTravelNeeds
      laneBuilt signsAndMarkingsImproved signalsImproved : Bool) : Bool :=
  !coveredUrbanRoadProject ||
    (plannedToStandard && consideringRoadAndTravelNeeds && laneBuilt &&
      signsAndMarkingsImproved && signalsImproved)

theorem planningWithoutLaneConstructionInsufficient :
    roadProjectLaneDutiesMet true true true false true true = false := by decide

example : roadProjectLaneDutiesMet true true true true true true = true := by decide
example : roadProjectLaneDutiesMet true true true true false true = false := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州电动自行车管理条例»
