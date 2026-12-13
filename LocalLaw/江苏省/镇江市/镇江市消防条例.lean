import Std

/- 《镇江市消防条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市消防条例»

/- 原文
第十条　本条例第九条第一款规定之外的消防安全重点单位和城乡居民社区，应当按照规定配备必要的消防器材，建立微型消防站。
微型消防站负责开展防火检查巡查、消防宣传、初起火灾扑救等工作，每季度至少开展一次消防演练。
-/

/- 第二款季度演练次数。微型消防站每季度至少开展一次消防演练。 -/
def quarterlyDrillsMeetMinimum (drillCount : Nat) : Prop :=
  1 ≤ drillCount

theorem quarterlyDrillMinimum (extraDrills : Nat) :
    quarterlyDrillsMeetMinimum (extraDrills + 1) := by
  unfold quarterlyDrillsMeetMinimum
  omega

example : quarterlyDrillsMeetMinimum 1 := by
  unfold quarterlyDrillsMeetMinimum
  decide

example : ¬ quarterlyDrillsMeetMinimum 0 := by
  unfold quarterlyDrillsMeetMinimum
  decide

/- 原文
第四十一条　学校、幼儿园应当至少确定一名专（兼）职消防辅导员，每学期至少开设两个课时的消防安全课程，至少组织开展一次消防演练。
-/

/- 学校和幼儿园的人员与学期教学下限。学校、幼儿园至少确定一名消防辅导员，每学期至少开设两课时消防安全课程并开展一次消防演练。 -/
def schoolTermMeetsMinimums (advisers classHours drills : Nat) : Prop :=
  1 ≤ advisers ∧ 2 ≤ classHours ∧ 1 ≤ drills

theorem schoolTermWithoutDrillFails (advisers classHours : Nat) :
    ¬ schoolTermMeetsMinimums advisers classHours 0 := by
  intro meets
  have drillMinimum : 1 ≤ (0 : Nat) := meets.2.2
  omega

example : schoolTermMeetsMinimums 1 2 1 := by
  unfold schoolTermMeetsMinimums
  decide

example : ¬ schoolTermMeetsMinimums 2 1 1 := by
  unfold schoolTermMeetsMinimums
  decide

end LocalLaw.«江苏省».«镇江市».«镇江市消防条例»


/- 《镇江市消防条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市消防条例».Extra21

/- 原文
第二十一条　生产、储存、使用、经营、运输危险化学品的单位，应当在其作业场所和安全设施、设备上设置明显的安全警示标志，载明危险化学品的品名、储量、危险特性、处置对策和安全防护措施等信息。
危险化学品集中区域应当统筹建设应对火灾事故的基础设施，建立危险化学品信息化系统，建设监测预警平台，健全火灾事故联动处置机制，完善应急处置预案，定期组织开展演练。
-/

/- 第一款警示标志义务。从事所列危险化学品业务的单位须在作业场所及安全设施设备设置明显警示标志。 -/
def chemicalWarningRequired21 (coveredBusiness workplace safetyFacility safetyEquipment : Bool) : Bool := coveredBusiness && (workplace || safetyFacility || safetyEquipment)
theorem chemicalWarningRequired21Positive : chemicalWarningRequired21 true false true false = true := rfl
example : chemicalWarningRequired21 true false true false = true := rfl
example : chemicalWarningRequired21 false true true true = false := rfl

/- 原文
第五十九条　开发区、工业园区、风景名胜区等区域的管理机构，依法履行本区域内的消防工作职责。
-/

/- 全文。列举区域管理机构在本区域依法履行消防职责。 -/
def zoneFireDuties59 (zoneAdministrator withinOwnArea fireResponsibility : Bool) : Bool := zoneAdministrator && withinOwnArea && fireResponsibility
theorem zoneFireDuties59Positive : zoneFireDuties59 true true true = true := rfl
example : zoneFireDuties59 true true true = true := rfl
example : zoneFireDuties59 true false true = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市消防条例».Extra21
