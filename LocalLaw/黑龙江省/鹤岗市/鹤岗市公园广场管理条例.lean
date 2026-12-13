import Std

/- 《鹤岗市公园广场管理条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2018-10-25，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市公园广场管理条例»

/- 原文
第六条　市公园广场行政主管部门负责组织实施本条例。
县（区）公园广场行政主管部门负责本辖区公园广场的保护和管理工作，由市公园广场行政主管部门管理的公园广场除外。
市、县（区）人民政府有关行政管理部门应当按照各自职责，协同实施本条例。
-/

/- 辖区公园广场的保护和管理职责。县（区）公园广场行政主管部门负责辖区的公园广场，市级主管部门管理的公园广场适用例外。 -/
def districtManagesPark (withinDistrict municipalManagement : Bool) : Bool :=
  withinDistrict && !municipalManagement

theorem municipalManagementExcludesDistrictResponsibility (withinDistrict : Bool) :
    districtManagesPark withinDistrict true = false := by
  simp [districtManagesPark]

example : districtManagesPark true false = true := by decide
example : districtManagesPark false false = false := by decide

/- 原文
第二十五条　犬类和其他具有攻击性或者恐吓性的宠物禁止携带进入综合公园、专类公园和公园广场管理机构规定禁止进入的其他公园广场，但盲人、肢体重残人士携带的导盲犬、扶助犬除外。
准许携带宠物进入公园广场的，应当以牵引等方式有效管护宠物，不得妨碍和危害他人，并即时清理排泄物。
-/

/- 携带犬类和其他具有攻击性或者恐吓性的宠物入园的限制及例外。限制适用于综合公园、专类公园以及管理机构规定禁止进入的其他公园广场。盲人、肢体重残人士携带导盲犬、扶助犬属于例外。 -/
def petEntryProhibited (restrictedPark coveredPet eligibleHandler assistanceDog : Bool) : Bool :=
  restrictedPark && coveredPet && !(eligibleHandler && assistanceDog)

theorem ordinaryDogRemainsProhibitedInRestrictedPark :
    petEntryProhibited true true true false = true := by decide

example : petEntryProhibited true true true true = false := by decide
example : petEntryProhibited true true false false = true := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市公园广场管理条例»
