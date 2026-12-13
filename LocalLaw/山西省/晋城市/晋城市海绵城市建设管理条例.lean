import Std

/- 《晋城市海绵城市建设管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市海绵城市建设管理条例»

/- 原文
第二十条　新建、改建、扩建工程项目应当按照下列规定同步配套建设海绵城市设施：
（一）道路与广场建设应当增强绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等扩大使用透水铺装，推行道路与广场雨水的收集、净化和利用；
（二）公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间；
（三）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用、微地形等措施，提高建筑与小区雨水的积存和滞蓄能力；
（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和合流制污水溢流污染；
（五）城市坑塘、河湖、湿地等水体的整治应当注重恢复和保护水系的自然连通，采取控源截污、清淤疏浚、生态修复等措施，恢复河流的自我净化、自我修复功能，构建城市良性水循环系统，改善水环境质量；
（六）海绵城市建设的其他要求。
-/

/- 第二项中新建、改建、扩建工程的公园和绿地建设。公园和绿地建设须同步配套建设海绵城市设施，采取低影响开发措施并为滞蓄周边区域雨水提供空间 -/
inductive ProjectWork where
  | newBuild | renovation | expansion | other
  deriving DecidableEq

def parkRequirements (work : ProjectWork)
    (isParkOrGreenSpace simultaneous lowImpact retentionSpace : Bool) : Bool :=
  match work with
  | .newBuild | .renovation | .expansion =>
      !isParkOrGreenSpace || (simultaneous && lowImpact && retentionSpace)
  | .other => true

theorem renovatedParkRequirements (simultaneous lowImpact retentionSpace : Bool) :
    parkRequirements .renovation true simultaneous lowImpact retentionSpace = true ↔
    simultaneous = true ∧ lowImpact = true ∧ retentionSpace = true := by
  cases simultaneous <;> cases lowImpact <;> cases retentionSpace <;> decide

example : parkRequirements .newBuild true true true true = true := by decide
example : parkRequirements .expansion true true true false = false := by decide

/- 原文
第二十一条　海绵城市建设设施设备在国家规定及合同约定的保修期限和保修范围内的，由建设单位或者合同约定的单位负责运行维护和管理；超过保修期限和保修范围的或未有明确合同约定的，按照下列规定进行运行维护和管理：
（一）城市公共绿地、道路、广场、水系、排水管网、停车场等市政公用基础设施项目的海绵设施设备由相关主管部门或者其委托的单位负责运行维护和管理；
（二）公共建筑、住宅小区、工业厂区等项目的海绵设施设备，由所有权人或者其委托的物业服务单位负责运行维护和管理；
（三）通过政府和社会资本合作、政府购买服务等模式建设的海绵城市设施设备，按照合同约定进行运行维护和管理；
（四）运行维护责任人不明确的，按照“谁使用、谁维护”的原则对海绵城市建设设施设备进行运行维护和管理。
-/

/- 第一项的市政公用基础设施项目。已确定适用保修期及保修范围以外或合同未明确时的责任规则时，由相关主管部门或其委托单位负责 -/
def municipalMaintenanceAssignment
    (fallbackApplies isMunicipalPublicInfrastructure
      assignedToDepartment assignedToDelegate : Bool) : Bool :=
  !(fallbackApplies && isMunicipalPublicInfrastructure) ||
    assignedToDepartment || assignedToDelegate

theorem missingMunicipalMaintenanceAssignment
    (fallbackApplies isMunicipalPublicInfrastructure : Bool) :
    municipalMaintenanceAssignment fallbackApplies isMunicipalPublicInfrastructure false false =
        false ↔ fallbackApplies = true ∧ isMunicipalPublicInfrastructure = true := by
  cases fallbackApplies <;> cases isMunicipalPublicInfrastructure <;> decide

example : municipalMaintenanceAssignment true true false true = true := by decide
example : municipalMaintenanceAssignment true true false false = false := by decide

/- 原文
第二十二条　海绵城市设施运行和维护单位应当建立健全管理机制，按照下列要求确保海绵城市设施设备功能稳定、长效运行：
（一）对海绵城市重要设施设备进行标识、登记造册；
（二）对海绵城市设施设备进行巡查、清理、养护和维修，并制定应急处置预案；
（三）对运行维护人员开展教育和培训；
（四）法律法规规定的其他责任
-/

/- 第一项的重要设施设备标识和登记造册。运行维护单位须为重要设施设备同时落实标识和登记造册 -/
def equipmentRecording (important marked registered : Bool) : Bool :=
  !important || (marked && registered)

theorem markedImportantEquipmentNeedsRegistration (registered : Bool) :
    equipmentRecording true true registered = registered := by
  rfl

example : equipmentRecording true true true = true := by decide
example : equipmentRecording true true false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市海绵城市建设管理条例»
