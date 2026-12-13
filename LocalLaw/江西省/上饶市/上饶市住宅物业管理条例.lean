import Std

/- 《上饶市住宅物业管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-06-19，施行日 2024-06-19
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例»

/- 原文
第七十二条　市、县（市、区）人民政府应当建立物业管理联席会议制度，召集住房和城乡建设、城市管理、公安等部门，街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会、业主代表和物业服务企业等方面的代表召开物业管理联席会议，研究解决物业管理工作中的下列重大问题：
（一）业主委员会未依法履行职责的问题；
（二）业主委员会换届过程中出现的问题；
（三）履行物业服务合同中出现的重大问题；
（四）物业服务企业在退出和交接过程中出现的问题；
（五）物业管理与相关专业经营单位协调和配合的问题；
（六）需要协调解决的其他物业管理问题。
-/

/- 物业管理联席会议所处理的重大问题。市、县（市、区）政府建立联席会议制度。本模型列明会议研究解决的重大问题，包括需要协调解决的其他物业管理问题 -/
def propertyMeetingScope
    (isMajor committeeDuty committeeElection contract handover serviceProvider otherCoordination : Bool) : Bool :=
  isMajor && (committeeDuty || committeeElection || contract || handover || serviceProvider || otherCoordination)

theorem contractOrHandoverIssueInMeetingScope
    (duty election contract handover provider other : Bool)
    (issue : contract = true ∨ handover = true) :
    propertyMeetingScope true duty election contract handover provider other = true := by
  rcases issue with h | h <;> simp [propertyMeetingScope, h]

example : propertyMeetingScope true false false false false false true = true := by decide
example : propertyMeetingScope false false false true false false false = false := by decide

/- 原文
第八十六条　上饶经济技术开发区、三清山风景名胜区和上饶高铁经济试验区的管理机构在辖区范围内履行对物业管理活动的监督管理职责。
-/

/- 三个指定区域内物业管理监督。三个指定区域的管理机构在各自辖区内承担物业管理活动的监督管理职责 -/
inductive PropertyOversightArea where
  | economicDevelopment
  | sanqingMountain
  | highSpeedRailEconomicPilot
  deriving DecidableEq

def areaAgencyHasOversight
    (agencyArea activityArea : PropertyOversightArea) (propertyManagementActivity : Bool) : Bool :=
  decide (agencyArea = activityArea) && propertyManagementActivity

theorem jurisdictionAloneDoesNotTriggerArticle86 (area : PropertyOversightArea) :
    areaAgencyHasOversight area area false = false := by simp [areaAgencyHasOversight]

example : areaAgencyHasOversight .sanqingMountain .sanqingMountain true = true := by decide
example : areaAgencyHasOversight .economicDevelopment .sanqingMountain true = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例»


/- 《上饶市住宅物业管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-06-19，施行日 2024-06-19
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例».Extra42

/- 原文
第四十二条　物业服务企业应当提供下列基本服务项目，并作为物业服务合同约定的内容：
（一）电梯、消防设施、人防工程、防雷装置、安全防范设施等特殊设施设备的安全运行、校验检修、维护保养；
（二）公共绿地、道路、场所等共用部位的养护、管理；
（三）公共照明、健身设施等共用设施设备的使用管理和维修养护；
（四）疏散通道、安全出口和消防车通道管理，车辆行驶和停放管理；
（五）二次供水水箱（水池）定期清洗、消毒和水质检测；
（六）环境卫生清扫保洁，病媒生物防制；
（七）物业管理区域外来人员和车辆登记管理，二十四小时安保值班和定期巡逻，监控视频实时监视并留存图像信息三十日以上；
（八）物业装饰装修活动管理；
（九）对违反法律法规、管理规约规定的行为进行劝阻、报告，对物业使用纠纷进行调解；
（十）物业共用部位、共用设施设备维修、改造费用的账务管理；
（十一）治安和消防等安全防范、公共秩序维护等事项的协助管理服务。
-/

/- 物业服务企业的基本服务及合同约定，节选第（二）（三）（八）（九）（十）项及第（四）项车辆管理部分。共同部位养护管理、共用设备使用管理与维修养护、车辆行驶停放管理、装修管理、违规劝阻报告、物业使用纠纷调解和相关维修改造费用账务管理，应当提供且作为物业服务合同内容 -/
inductive BasicPropertyService where
  | commonAreaMaintenanceAndManagement
  | sharedEquipmentUseManagementAndMaintenance
  | vehicleTravelAndParkingManagement
  | decorationAndRenovationManagement
  | discourageAndReportViolations
  | mediatePropertyUseDisputes
  | accountsForSharedRepairAndRenovation
  deriving DecidableEq

def modeledPropertyServices : List BasicPropertyService :=
  [.commonAreaMaintenanceAndManagement, .sharedEquipmentUseManagementAndMaintenance,
   .vehicleTravelAndParkingManagement, .decorationAndRenovationManagement,
   .discourageAndReportViolations, .mediatePropertyUseDisputes, .accountsForSharedRepairAndRenovation]

def modeledPropertyServiceCompliance
    (provided contracted : BasicPropertyService → Bool) : Bool :=
  modeledPropertyServices.all (fun service => provided service && contracted service)

theorem commonAreaMaintenanceMustBeContracted :
    modeledPropertyServiceCompliance (fun _ => true)
      (fun service => decide (service ≠ .commonAreaMaintenanceAndManagement)) = false := by decide

example : modeledPropertyServiceCompliance (fun _ => true) (fun _ => true) = true := by decide
example : modeledPropertyServiceCompliance
    (fun service => decide (service ≠ .mediatePropertyUseDisputes)) (fun _ => true) = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例».Extra42
