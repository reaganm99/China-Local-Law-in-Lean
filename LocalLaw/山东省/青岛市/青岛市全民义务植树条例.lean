import Std

/- 《青岛市全民义务植树条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市全民义务植树条例»

/- 原文
第一条　为了深入开展全民义务植树活动，加快绿化进程，保护和改善生态环境，促进经济和社会发展，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
-/

/- 立法目的。将促进绿化并保护和改善生态环境作为本条所列目的的一个组合。 -/
def greeningAndEnvironment (advancesGreening protectsEnvironment : Bool) : Bool :=
  advancesGreening && protectsEnvironment
theorem greeningAndEnvironmentRule : greeningAndEnvironment true false = false := by decide
example : greeningAndEnvironment true true = true := by decide
example : greeningAndEnvironment false true = false := by decide

/- 原文
第三条　本条例所称义务植树是指适龄公民按规定参加无报酬的植树和种草、育苗、林木管护等绿化劳动。
本条例所称适龄公民是指十一周岁至六十周岁的男性公民和十一周岁至五十五周岁的女性公民，但丧失劳动能力者除外。
-/

/- 适龄公民。最低年龄为十一周岁，男性最高六十周岁，女性最高五十五周岁，丧失劳动能力者除外。 -/
def eligibleCitizen (age : Nat) (male unableToWork : Bool) : Bool :=
  !unableToWork && decide (11 ≤ age ∧ age ≤ if male then 60 else 55)
theorem eligibleCitizenRule : eligibleCitizen 60 true false = true := by decide
example : eligibleCitizen 55 false false = true := by decide
example : eligibleCitizen 56 false false = false := by decide

/- 原文
第六条　市、区(市)人民政府设立的绿化委员会负责本行政区域义务植树的组织领导工作，其办事机构设在同级人民政府义务植树行政主管部门。
市、区(市)义务植树行政主管部门负责本辖区义务植树的管理工作。
-/

/- 绿化委员会职责。绿化委员会负责组织领导本行政区域义务植树。 -/
def committeeOrganizes (withinJurisdiction voluntaryTreePlanting : Bool) : Bool :=
  withinJurisdiction && voluntaryTreePlanting
theorem committeeOrganizesRule : committeeOrganizes true false = false := by decide
example : committeeOrganizes true true = true := by decide
example : committeeOrganizes false true = false := by decide

/- 原文
第十三条　义务植树所需种苗按照下列规定解决：
(一)城市公共绿地内义务植树所需种苗，由义务植树行政主管部门负责解决；
(二)单位用地范围内义务植树所需种苗，由该单位自行解决；
(三)其他区域的义务植树所需种苗，由林权所有单位负责解决。因绿化任务重，资金困难，确实无力解决全部种苗的，其费用由义务植树行政主管部门申请本级人民政府，由同级财政酌情解决。
-/

/- 公共绿地与单位用地种苗。公共绿地由主管部门解决种苗，单位用地由该单位解决。 -/
def departmentSuppliesSeedlings (publicGreenSpace unitLand : Bool) : Bool :=
  publicGreenSpace && !unitLand
theorem departmentSuppliesSeedlingsRule : departmentSuppliesSeedlings true false = true := by decide
example : departmentSuppliesSeedlings true false = true := by decide
example : departmentSuppliesSeedlings false true = false := by decide

/- 原文
第十四条　在国有土地上义务栽植的树木(含花草，下同)归土地使用者所有；无土地使用者的，由市、区(市)人民政府依法确定所有权。
在集体所有土地上义务栽植的树木，归集体单位所有；另有合同约定的，按合同约定确定所有权。
-/

/- 国有土地树木所有权。对国有土地上义务栽植且有土地使用者的情形，确定使用者所有。 -/
def landUserOwnsTrees (stateOwnedLand hasLandUser : Bool) : Bool :=
  stateOwnedLand && hasLandUser
theorem landUserOwnsTreesRule : landUserOwnsTrees true false = false := by decide
example : landUserOwnsTrees true true = true := by decide
example : landUserOwnsTrees false true = false := by decide

/- 原文
第十六条　义务栽植的树木，由所有权人或者管护责任单位负责养护管理。
-/

/- 养护责任。树木所有权人或者管护责任单位负责养护管理。 -/
def hasMaintenanceDuty (isOwner isMaintenanceUnit : Bool) : Bool :=
  isOwner || isMaintenanceUnit
theorem hasMaintenanceDutyRule : hasMaintenanceDuty true false = true := by decide
example : hasMaintenanceDuty false true = true := by decide
example : hasMaintenanceDuty false false = false := by decide

/- 原文
第十七条　在义务植树活动中有下列情况之一的，由人民政府或者绿化委员会予以表彰奖励：
(一)完成义务植树任务成绩显著的；
(二)管护树木和造林绿化设施成绩显著的；
(三)无偿提供义务植树资金或者种苗有突出贡献的；
(四)有其他突出贡献的。
-/

/- 表彰奖励条件。任务完成或管护成绩显著、无偿资助有突出贡献以及其他突出贡献均构成表彰奖励事由。 -/
def qualifiesForCommendation (task care donation other : Bool) : Bool :=
  task || care || donation || other
theorem qualifiesForCommendationRule : qualifiesForCommendation false false true false = true := by decide
example : qualifiesForCommendation false true false false = true := by decide
example : qualifiesForCommendation false false false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市全民义务植树条例»
