import Std

/- 《河北省非煤矿山综合治理条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-06-02，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
-/

namespace LocalLaw.«河北省».«本级».«河北省非煤矿山综合治理条例»

/- 原文
第二十条　非煤矿山企业是依法划定的其矿区范围内综合治理的责任主体，应当按照边生产、边治理、边恢复的原则开采矿产资源、加工矿产品，保护矿山地质环境，及时治理恢复被破坏的环境，依法做好地质灾害防治、山体修复、水土保持、植被恢复和土地复垦工作，提高非煤矿山修复治理水平。
非煤矿山企业应当建立以下非煤矿山综合治理责任制度，明确负责人和相关人员的责任：
（一）矿产资源保护和利用管理制度；
（二）非煤矿山地质环境保护和综合治理制度；
（三）安全生产责任制和安全生产规章制度；
（四）污染防治和生态环境保护制度；
（五）非煤矿山综合治理应急预案制度；
（六）非煤矿山综合治理工作台账制度；
（七）法律法规规定的其他综合治理制度。
-/

/- 第二款所列管理制度中的资源管理、环境治理、生态保护和台账。四项制度均应建立，并明确负责人和相关人员责任 -/
def governanceAdministration (resource geology ecology ledger roles : Bool) : Bool :=
  resource && geology && ecology && ledger && roles

theorem unclearRolesPreventAdministrativeCompliance (resource geology ecology ledger : Bool) :
    governanceAdministration resource geology ecology ledger false = false := by
  simp [governanceAdministration]

example : governanceAdministration true true true true true = true := by decide
example : governanceAdministration true true true false true = false := by decide

/- 原文
第三十六条　下列区域内的企业治理责任主体灭失或者不明非煤矿山为重点治理矿山：
（一）国家公园、自然保护区、风景名胜区、饮用水水源保护区、地质遗迹保护区、文物保护区、生态脆弱区等区域内以及已划定的生态控制线、生态保护红线范围内；
（二）河湖和水库周边两公里范围内；
（三）铁路、高速公路、国道、省道等主要交通干线两侧两公里范围内；
（四）设区的市城市开发边界外三公里范围内、县级城市开发边界外两公里范围内；
（五）法律法规规定的其他区域。
-/

/- 第二至第四项的重点治理距离标准。责任主体灭失或不明时，河湖水库或主要交通干线两侧的两公里范围及城市开发边界外的规定距离均可触发重点治理认定 -/
def priorityByDistance (responsibilityLostOrUnknown : Bool)
    (water trunkRoute districtOutside countyOutside : Option Nat) : Bool :=
  let within (distance : Option Nat) (limit : Nat) :=
    distance.any (fun meters => decide (meters ≤ limit))
  responsibilityLostOrUnknown &&
    (within water 2000 || within trunkRoute 2000 ||
     within districtOutside 3000 || within countyOutside 2000)

theorem withinDistrictCityThreshold (meters : Nat) (h : meters ≤ 3000) :
    priorityByDistance true none none (some meters) none = true := by
  simp [priorityByDistance, Option.any, h]

example : priorityByDistance true none none (some 3000) none = true := by decide
example : priorityByDistance true none none none (some 2001) = false := by decide
example : priorityByDistance false (some 500) none none none = false := by decide

end LocalLaw.«河北省».«本级».«河北省非煤矿山综合治理条例»
