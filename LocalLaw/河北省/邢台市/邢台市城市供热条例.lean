import Std

/- 《邢台市城市供热条例》
邢台市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城市供热条例»

/- 原文
第十四条　需要并入集中供热管网的新用户，应在本采暖期上一年度的九月三十日前向供热单位递交申请。用热单位应在当年六月三十日前办理完供热用热手续。
-/

/- 首句的新用户并网申请和第二句的用热单位手续期限。需并入集中供热管网的新用户须在本采暖期上一年度九月三十日前向供热单位递交申请，用热单位须在当年六月三十日前办完供热用热手续 -/
def heatingConnectionDeadlinesComply
    (newUserNeedsConnection isHeatUsingUnit applicationTimelyToSupplier proceduresTimely : Bool) :
    Bool :=
  (!newUserNeedsConnection || applicationTimelyToSupplier) &&
    (!isHeatUsingUnit || proceduresTimely)

theorem timelyProceduresDoNotCureLateConnectionApplication :
    heatingConnectionDeadlinesComply true true false true = false := rfl

example : heatingConnectionDeadlinesComply true true true true = true := rfl
example : heatingConnectionDeadlinesComply true true true false = false := rfl
example : heatingConnectionDeadlinesComply false true false true = true := rfl

/- 原文
第三十二条　单位或者个人造成供热设施（单位或者个人负责维护部分除外）损坏，应当及时通知供热单位组织抢修，并承担相应的抢修费用。
应对重大突发事件，需要政府投资的，由同级人民政府批准。
-/

/- 第一款的供热设施损坏。单位或个人造成供热设施损坏且损坏部分不由单位或个人负责维护的，应及时通知供热单位组织抢修并承担相应费用 -/
def heatingDamageResponseComplies
    (causedDamage privatelyMaintained notifiedSupplierTimely coversRepairCosts : Bool) : Bool :=
  !(causedDamage && !privatelyMaintained) || (notifiedSupplierTimely && coversRepairCosts)

theorem notificationAloneDoesNotSatisfyRepairDuties :
    heatingDamageResponseComplies true false true false = false := rfl

example : heatingDamageResponseComplies true false true true = true := rfl
example : heatingDamageResponseComplies true false true false = false := rfl
example : heatingDamageResponseComplies true true false false = true := rfl

end LocalLaw.«河北省».«邢台市».«邢台市城市供热条例»


/- 《邢台市城市供热条例》
邢台市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城市供热条例».Extra9

/- 原文
第九条　集中供热管网覆盖范围以外的区域，以及集中供热管网负荷已满区域，新建建筑或未接入集中供热的既有建筑，应采用其他清洁能源供热方式供热，并逐步纳入统一的集中供热范围。
-/

/- 其他清洁能源供热与逐步纳入集中供热。地区在集中供热管网外或管网负荷已满，且属于新建建筑或未接入的既有建筑时，两项供热要求均适用。 -/
def heatingRequirements (outsideNetwork atCapacity newBuilding alreadyConnected : Bool) :
    Bool × Bool :=
  let covered := (outsideNetwork || atCapacity) && (newBuilding || !alreadyConnected)
  (covered, covered)

theorem capacityReachedRequiresCleanHeating :
    heatingRequirements false true false false = (true, true) := rfl

example : heatingRequirements true false true false = (true, true) := rfl
example : heatingRequirements false true false true = (false, false) := rfl

/- 原文
第三十三条　市、县级人民政府和相关部门工作人员在供热管理过程中，有玩忽职守、滥用职权、徇私舞弊、不作为等行为的，依法给予处分，构成犯罪的依法追究刑事责任。
-/

/- 供热管理人员处分及刑事责任。以条文列举的不当行为判断处分；是否构成犯罪作为独立事实输入，构成犯罪的依法追究。 -/
def heatingStaffConsequences (neglect abuse favoritism inaction crime : Bool) :
    Bool × Bool :=
  let misconduct := neglect || abuse || favoritism || inaction
  (misconduct, misconduct && crime)

theorem inactionWithoutCrimeTriggersDiscipline :
    heatingStaffConsequences false false false true false = (true, false) := rfl

example : heatingStaffConsequences false true false false true = (true, true) := rfl
example : heatingStaffConsequences false false false false false = (false, false) := rfl

end LocalLaw.«河北省».«邢台市».«邢台市城市供热条例».Extra9
