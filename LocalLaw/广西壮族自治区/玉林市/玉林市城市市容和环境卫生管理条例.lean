import Std

/- 《玉林市城市市容和环境卫生管理条例》
玉林市人民代表大会常务委员会 · 索引公布日 2016-12-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。
-/

/- 城市市容和环境卫生工作原则。规定统一领导、属地负责、专业管理、公众参与 -/
def principlesRequirePublicParticipationRule (unifiedLeadership territorialResponsibility professionalManagement publicParticipation : Bool) : Bool :=
  unifiedLeadership && territorialResponsibility && professionalManagement && publicParticipation
theorem principlesRequirePublicParticipation : principlesRequirePublicParticipationRule true true true false = false := by rfl
example : principlesRequirePublicParticipationRule true true true true = true := by decide
example : principlesRequirePublicParticipationRule true true true false = false := by decide

/- 原文
第三十二条　任何单位和个人不得在县级以上人民政府禁止的时段和区域内燃放烟花爆竹。
-/

/- 政府禁令层级与时空条件。县级以上政府规定的禁放时段和区域构成该条禁止情形的条件 -/
def banRequiresCoveredTimeRule (countyOrHigher coveredTime coveredArea : Bool) : Bool :=
  countyOrHigher && coveredTime && coveredArea
theorem banRequiresCoveredTime : banRequiresCoveredTimeRule true false true = false := by rfl
example : banRequiresCoveredTimeRule true true true = true := by decide
example : banRequiresCoveredTimeRule true true false = false := by decide

/- 原文
第四十二条　住宅小区的物业服务企业有权制止下列行为：
（一）乱扔垃圾、乱排污水；
（二）乱张贴、乱刻画、乱涂写、乱悬挂、乱堆放、乱搭盖；
（三）损坏公共照明、绿地等共用配套设施；
（四）随意停放车辆，妨碍消防通道和道路畅通；
（五）擅自占用住宅小区内的道路、公共场地或者其他共用部位、共用设施设备摆摊设点经营。
-/

/- 物业制止权第一项。住宅小区物业服务企业有权制止乱扔垃圾、乱排污水 -/
def propertyMayStopWastewaterDischargeRule (residentialPropertyService littering improperWastewaterDischarge : Bool) : Bool :=
  residentialPropertyService && (littering || improperWastewaterDischarge)
theorem propertyMayStopWastewaterDischarge : propertyMayStopWastewaterDischargeRule true false true = true := by rfl
example : propertyMayStopWastewaterDischargeRule true false true = true := by decide
example : propertyMayStopWastewaterDischargeRule true false false = false := by decide

/- 原文
第六十一条　违反本条例第四十七条规定，城市道路行驶的车辆，运载散体、流体物质的，未采取严实密封的防护设施，泄漏、遗撒的，责令立即清理，处一千元以上一万元以下罚款；车辆轮胎带泥驶入城市道路造成污染的，责令立即清理，拒不清理的，可以扣押车辆，处一千元以上一万元以下罚款。
-/

/- 散体流体物质车辆遗撒分支。城市道路车辆运载散体、流体物质，未严实密封且发生泄漏遗撒时，责令立即清理，并处一千至一万元罚款 -/
def spillFineInRange (cityRoad bulkOrLiquid sealed spilled : Bool) (yuan : Nat) : Bool :=
  cityRoad && bulkOrLiquid && !sealed && spilled && decide (1000 ≤ yuan ∧ yuan ≤ 10000)
theorem spillFineLowerBound : spillFineInRange true true false true 1000 = true := by decide
example : spillFineInRange true true false true 10000 = true := by decide
example : spillFineInRange true true false true 10001 = false := by decide
example : spillFineInRange true true true true 1000 = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市城市市容和环境卫生管理条例»
