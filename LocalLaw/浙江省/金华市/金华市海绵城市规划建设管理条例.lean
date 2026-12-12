import Std

/- 《金华市海绵城市规划建设管理条例》
金华市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
-/

namespace LocalLaw.«浙江省».«金华市».«金华市海绵城市规划建设管理条例»

/- 原文
第七条　市、县（市）人民政府编制或者修改国土空间总体规划，应当编制海绵城市篇章，明确江河、湖库、湿地、坑塘等水生态保护要求，确定海绵城市建设目标和内涝防治标准、年径流总量控制率等重要控制指标。
-/

/- 国土空间总体规划海绵城市篇章。市或县（市）政府编制或修改总体规划时，应编制篇章并明确保护要求、目标及控制指标 -/
def spongeChapterSatisfied (cityOrCounty drafting revising chapter
    ecology goal floodStandard runoffRate otherIndicators : Bool) : Bool :=
  !(cityOrCounty && (drafting || revising)) ||
    (chapter && ecology && goal && floodStandard && runoffRate && otherIndicators)

theorem missingRunoffTarget (drafting revising chapter ecology goal floodStandard other : Bool)
    (h : (drafting || revising) = true) :
    spongeChapterSatisfied true drafting revising chapter ecology goal floodStandard false other = false := by
  cases drafting <;> cases revising <;> simp_all [spongeChapterSatisfied]

example : spongeChapterSatisfied true false true true true true true true true = true := by decide
example : spongeChapterSatisfied true false true true true true true false true = false := by decide

/- 原文
第十条　新建、改建、扩建建设项目，应当按照下列要求因地制宜建设海绵城市设施：
（一）建筑与小区采用绿化屋顶、透水路面、雨水花园等，配套建设雨水收集利用设施，提高雨水积存和滞蓄能力；
（二）道路、广场和停车场采用透水路面、生物滞留、雨水调蓄等，增强雨水消纳能力；
（三）公园和绿地采用雨水花园、下凹式绿地、雨水湿地等，提升周边区域雨水滞蓄能力；
（四）城市排水防涝设施与河流排涝工程有效衔接，科学布局排水系统、雨水调蓄空间，提高内涝防治水平；
（五）小微企业园配建雨水收集、蓄存和利用等设施，减少非透水性硬质铺装面积，工矿企业因地制宜配置海绵城市设施；
（六）法律、法规规定的其他建设要求。
-/

/- 建筑与小区的海绵城市设施。新建、改建或扩建的建筑与小区须因地制宜采用适当措施并配套雨水收集利用设施 -/
def buildingSpongeSatisfied (building newBuild rebuild expand localMeasures rainwater : Bool) : Bool :=
  !(building && (newBuild || rebuild || expand)) || (localMeasures && rainwater)

theorem buildingRequiresRainwaterFacilities (newBuild rebuild expand rainwater : Bool)
    (h : (newBuild || rebuild || expand) = true) :
    buildingSpongeSatisfied true newBuild rebuild expand true rainwater = rainwater := by
  simp [buildingSpongeSatisfied, h]

example : buildingSpongeSatisfied true false true false true true = true := by decide
example : buildingSpongeSatisfied true false true false true false = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市海绵城市规划建设管理条例»
