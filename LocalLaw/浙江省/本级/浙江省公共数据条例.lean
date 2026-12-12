import Std

/- 《浙江省公共数据条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-26
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公共数据条例»

/- 原文
第三条　本条例所称公共数据，是指本省国家机关、法律法规规章授权的具有管理公共事务职能的组织以及供水、供电、供气、公共交通等公共服务运营单位（以下统称公共管理和服务机构），在依法履行职责或者提供公共服务过程中收集、产生的数据。
根据本省应用需求，税务、海关、金融监督管理等国家有关部门派驻浙江管理机构提供的数据，属于本条例所称公共数据。
-/

/- 两款规定的公共数据范围。公共管理和服务机构在依法履职或提供公共服务过程中收集或产生的数据，以及符合本省应用需求且由国家有关部门派驻浙江管理机构提供的数据，均纳入范围。 -/
def publicDataScope (localInstitution dutyOrService collectedOrGenerated
    provincialNeed providedByStationedAgency : Bool) : Bool :=
  (localInstitution && dutyOrService && collectedOrGenerated) ||
  (provincialNeed && providedByStationedAgency)

theorem stationed_agency_route_is_sufficient
    (localInstitution dutyOrService collectedOrGenerated : Bool) :
    publicDataScope localInstitution dutyOrService collectedOrGenerated true true = true := by
  simp [publicDataScope]

example : publicDataScope true true true false false = true := by decide
example : publicDataScope false false false true true = true := by decide
example : publicDataScope true false true true false = false := by decide

/- 原文
第二十四条　公共管理和服务机构需要通过共享获取数据的，应当向数据提供单位的同级公共数据主管部门提出申请，明确使用依据、使用场景、使用范围、共享方式、使用时限等，通过统一的公共数据共享通道以接口调用、批量数据使用等方式获取数据。
无法按照前款规定获取数据的，可以向公共数据主管部门提交数据需求清单，由公共数据主管部门与相关公共管理和服务机构协商解决。
-/

/- 两款的共享申请与需求清单路径。需要共享获取数据的公共管理和服务机构在按第一款无法获取时，可以向公共数据主管部门提交数据需求清单。 -/
def demandListAvailable (institution needsSharing ordinaryAccessPossible : Bool) : Bool :=
  institution && needsSharing && !ordinaryAccessPossible

theorem ordinary_access_excludes_list_trigger (institution needsSharing : Bool) :
    demandListAvailable institution needsSharing true = false := by
  simp [demandListAvailable]

example : demandListAvailable true true false = true := by decide
example : demandListAvailable true true true = false := by decide
example : demandListAvailable false true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公共数据条例»
