import Std

/- 《延安市宝塔山保护条例》
延安市人民代表大会常务委员会 · 索引公布日 2024-12-04，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
-/

namespace LocalLaw.«陕西省».«延安市».«延安市宝塔山保护条例»

/- 原文
第十七条　任何单位、个人不得从事下列活动：
（一）擅自在宝塔保护区内爆破、削坡、进行工程建设以及从事其他可能引发地质灾害的活动；
（二）转让、抵押宝塔山文物，将文物作为企业资产经营；
（三）擅自改变保护区内国有土地使用用途；
（四）保护区内设置固体废弃物堆放场所；
（五）未经无人驾驶航空器飞行主管部门批准，在宝塔山禁飞区域实施无人驾驶航空器飞行、拍摄活动；
（六）在宝塔山从事种植、放牧等破坏植被的活动；
（七）携带火种、易燃、易爆物品等危险物品进入保护区；
（八）从事法律法规禁止的其他活动。
-/

/- 第二、三、四、六项。将转让、抵押、企业资产经营、擅自改变国有土地用途、设置固废堆放场所及破坏植被纳入本模型。 -/
def enumeratedBan (transfer mortgage businessUse unauthorizedLandUse wasteSite vegetationDamage : Bool) : Bool :=
  transfer || mortgage || businessUse || unauthorizedLandUse || wasteSite || vegetationDamage

theorem wasteSiteTriggersBan (transfer mortgage businessUse unauthorizedLandUse vegetationDamage : Bool) :
    enumeratedBan transfer mortgage businessUse unauthorizedLandUse true vegetationDamage = true := by
  cases transfer <;> cases mortgage <;> cases businessUse <;> cases unauthorizedLandUse <;> rfl

example : enumeratedBan false false false false true false = true := by decide
example : enumeratedBan false false false false false false = false := by decide

/- 原文
第二十五条　市林业部门、保护管理责任人应当在各自管辖范围内采取抚育间伐、补植补造和林分改造和病虫害防治等措施，保护宝塔山山体生态多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强宝塔山山体的生态功能。
-/

/- 职责主体及管辖范围。市林业部门和保护管理责任人各在其管辖范围内负有采取生态保护措施的职责。 -/
inductive ForestActor where
  | cityForestry
  | protectionManager
  | other

def forestMeasureDuty : ForestActor → Bool → Bool
  | .cityForestry, within | .protectionManager, within => within
  | .other, _ => false

theorem managerDutyWithinJurisdiction :
    forestMeasureDuty .protectionManager true = true := rfl

example : forestMeasureDuty .cityForestry true = true := rfl
example : forestMeasureDuty .protectionManager false = false := rfl

end LocalLaw.«陕西省».«延安市».«延安市宝塔山保护条例»
