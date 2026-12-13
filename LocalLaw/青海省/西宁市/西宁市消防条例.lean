import Std

/- 《西宁市消防条例》
西宁市人民代表大会常务委员会 · 索引公布日 2023-10-25，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市消防条例»

/- 原文
第六条　市、县（区）人民政府推动智慧消防建设，将消防物联网建设应用纳入数字基础设施建设，为火灾防控、风险监测、预警评估、火灾扑救和应急救援提供技术支持。
-/

/- 智慧消防建设的政府职责。市和县（区）人民政府推动智慧消防建设，并把条例所涉建设应用纳入数字基础设施建设。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | other

def directsSmartFireProgram : GovernmentLevel → Bool
  | .city | .countyOrDistrict => true
  | .other => false

def digitalInfrastructurePlanningComplete
    (level : GovernmentLevel) (promotesProgram includesProject : Bool) : Bool :=
  !directsSmartFireProgram level || (promotesProgram && includesProject)

theorem cityAndCountyIncludeProject (promotesProgram : Bool) :
    digitalInfrastructurePlanningComplete .city promotesProgram false = false ∧
    digitalInfrastructurePlanningComplete .countyOrDistrict promotesProgram false = false := by
  cases promotesProgram <;> decide

example : digitalInfrastructurePlanningComplete .city true true = true := by decide
example : digitalInfrastructurePlanningComplete .countyOrDistrict false true = false := by decide

/- 原文
第七条　消防站、消防供水、消防通信、消防车通道等公共消防设施应当与城乡基础设施同步规划、设计、建设，经验收合格后投入使用，并由城乡建设主管部门告知消防救援机构，共享图纸等资料。
对已经批准的城乡消防规划中确定的消防站等消防设施用地，应当予以控制预留，任何单位和个人不得改变用途或者占用。
消防救援机构发现公共消防设施损坏的，及时通知管理单位修复。
-/

/- 公共消防设施损坏的行政通知职责。消防救援机构发现公共消防设施损坏时，应及时通知管理单位修复。 -/
def repairNoticeRequired (publicFacility damageDiscovered : Bool) : Bool :=
  publicFacility && damageDiscovered

def repairNoticeDutySatisfied (publicFacility damageDiscovered timelyNoticeToManager : Bool) :
    Bool :=
  !repairNoticeRequired publicFacility damageDiscovered || timelyNoticeToManager

theorem discoveredDamageRequiresTimelyNotice (timelyNoticeToManager : Bool) :
    repairNoticeDutySatisfied true true timelyNoticeToManager = true ↔
      timelyNoticeToManager = true := by rfl

example : repairNoticeDutySatisfied true true true = true := by decide
example : repairNoticeDutySatisfied true true false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市消防条例»
