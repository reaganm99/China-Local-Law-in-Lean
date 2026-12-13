import Std

/- 《咸阳市东庄水库库区周边管理条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市东庄水库库区周边管理条例»

/- 原文
第八条　市、库区周边县（市）发展改革行政主管部门应当会同水利、自然资源、生态环境、农业农村等部门，根据市国土空间总体规划和渭河生态区保护利用规划，做好相关产业发展规划衔接工作，发布库区周边产业发展指导目录，定期评估调整禁止和限制类产业目录。严格控制在库区周边布局高耗水、高污染或者高耗能项目。
-/

/- 库区周边项目布局。库区周边高耗水、高污染或高耗能项目的布局受到严格控制。 -/
def strictLayoutControl (nearReservoir highWater highPollution highEnergy : Bool) : Bool :=
  nearReservoir && (highWater || highPollution || highEnergy)

theorem strictLayoutControlWhenTriggered (nearReservoir highWater highPollution highEnergy : Bool) (h : nearReservoir = true) (hw : highWater = true) :
    strictLayoutControl nearReservoir highWater highPollution highEnergy = true := by
  simp [strictLayoutControl, *]

example : strictLayoutControl true false false true = true := by decide
example : strictLayoutControl false true true true = false := by decide

/- 原文
第十七条　市、库区周边县（市）林业行政主管部门应当组织实施库区周边天然林、野生动植物栖息地保护工程，建立库区周边森林资源动态监测体系，加强对库区周边林业有害生物的监测、检疫和防治。
-/

/- 森林资源动态监测。市、库区周边县市的林业主管部门对库区周边承担建立森林资源动态监测体系的职责。 -/
def forestMonitoringDuty (cityOrNearbyCounty forestryAuthority nearbyForest : Bool) : Bool :=
  cityOrNearbyCounty && forestryAuthority && nearbyForest

theorem forestMonitoringDutyWhenTriggered (cityOrNearbyCounty forestryAuthority nearbyForest : Bool) (h : cityOrNearbyCounty = true) (ha : forestryAuthority = true) (hf : nearbyForest = true) :
    forestMonitoringDuty cityOrNearbyCounty forestryAuthority nearbyForest = true := by
  simp [forestMonitoringDuty, *]

example : forestMonitoringDuty true true true = true := by decide
example : forestMonitoringDuty true false true = false := by decide

/- 原文
第三十三条　本条例关于东庄水库库区保护范围的含义，是指为确保水库安全，在库区管理范围基础上外延的一定区域，具体为坝址以上、库区两岸土地征用线以上至第一道分水岭脊线之间的陆地。
-/

/- 东庄水库库区保护范围。模型使用坝址上游、土地征用线以上至第一道分水岭及陆地条件。 -/
def reservoirProtectionArea (upstream withinBoundaryBand land : Bool) : Bool :=
  upstream && withinBoundaryBand && land

theorem reservoirProtectionAreaWhenTriggered (upstream withinBoundaryBand land : Bool) (h : upstream = true) (hb : withinBoundaryBand = true) (hl : land = true) :
    reservoirProtectionArea upstream withinBoundaryBand land = true := by
  simp [reservoirProtectionArea, *]

example : reservoirProtectionArea true true true = true := by decide
example : reservoirProtectionArea true false true = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市东庄水库库区周边管理条例»
