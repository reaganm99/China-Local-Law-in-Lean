import Std

/- 《台州市居家养老服务条例》
台州市人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
-/

namespace LocalLaw.«浙江省».«台州市».«台州市居家养老服务条例»

/- 原文
第六条　民政部门是本行政区域内居家养老服务工作的主管部门，负责居家养老服务统筹推进、业务指导、监督管理工作。
卫生健康、医疗保障部门负责本行政区域内居家老年人健康卫生与医疗保障工作，推动医养康养结合。
发展和改革、教育、公安、司法行政、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、农业农村、文化和广电旅游体育、应急管理、国有资产管理、市场监督管理、城市管理、公共数据、消防救援等部门和机构，按照各自职责共同做好居家养老服务相关工作。
工会、共青团、妇联、残联、工商联等人民团体按照各自职责协助做好居家养老服务相关工作。
-/

/- 第一款民政部门职责。民政部门主管本行政区域居家养老服务，承担统筹推进、业务指导和监督管理三项职责 -/
inductive CivilAffairsDuty where
  | coordination | professionalGuidance | supervision

def assignedHomeCareDuty (isLocalCivilAffairsDepartment : Bool)
    (_duty : CivilAffairsDuty) : Bool :=
  isLocalCivilAffairsDepartment

theorem civil_affairs_has_all_three_duties {isLocalCivilAffairsDepartment : Bool}
    (isCompetent : isLocalCivilAffairsDepartment = true) (duty : CivilAffairsDuty) :
    assignedHomeCareDuty isLocalCivilAffairsDepartment duty = true :=
  isCompetent

example : assignedHomeCareDuty true .coordination = true := by decide
example : assignedHomeCareDuty false .supervision = false := by decide

/- 原文
第三十五条　乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心、居家养老服务机构使用水、电、燃气等按照居民生活类价格收取费用。
-/

/- 三类居家养老服务设施的水、电、燃气收费。乡镇街道中心、村社区照料中心和居家养老服务机构使用所列公用事业服务时按居民生活类价格收费 -/
inductive HomeCareFacility where
  | townshipOrSubdistrictCenter | villageOrCommunityCenter | homeCareInstitution

inductive ListedUtility where
  | water | electricity | gas

def appliesResidentialRate (_facility : HomeCareFacility) (_utility : ListedUtility)
    (usesUtility : Bool) : Bool :=
  usesUtility

theorem listed_facilities_receive_residential_pricing
    (facility : HomeCareFacility) (utility : ListedUtility) {usesUtility : Bool}
    (actuallyUses : usesUtility = true) :
    appliesResidentialRate facility utility usesUtility = true :=
  actuallyUses

example : appliesResidentialRate .townshipOrSubdistrictCenter .water true = true := by decide
example : appliesResidentialRate .homeCareInstitution .gas false = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市居家养老服务条例»
