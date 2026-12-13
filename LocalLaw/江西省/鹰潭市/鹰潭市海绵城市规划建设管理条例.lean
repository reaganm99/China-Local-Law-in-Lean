import Std

/- 《鹰潭市海绵城市规划建设管理条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2023-08-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市海绵城市规划建设管理条例»

/- 原文
第十二条　运行维护单位应当建立相关维护管理制度和操作规程，配备专人管理，按照相关技术标准要求进行养护维修，定期对设施进行监测评估，确保设施正常运行。
运行维护单位未按照前款要求进行养护维修，造成海绵城市设施损坏或者无法发挥正常功能的，应当及时恢复。
-/

/- 海绵城市设施的运行维护与及时恢复。记录制度、操作规程、专人管理、按标准养护维修及定期监测评估。未依要求养护维修且因此造成损坏或不能正常发挥功能时，应及时恢复。 -/
structure MaintenanceMeasures where
  hasMaintenanceRules : Bool
  hasOperatingProcedures : Bool
  hasDesignatedPersonnel : Bool
  maintainsToTechnicalStandards : Bool
  monitorsAndEvaluatesPeriodically : Bool

def requiredMaintenanceMeasuresMet (measures : MaintenanceMeasures) : Bool :=
  measures.hasMaintenanceRules && measures.hasOperatingProcedures &&
    measures.hasDesignatedPersonnel && measures.maintainsToTechnicalStandards &&
    measures.monitorsAndEvaluatesPeriodically

def timelyRestorationRequired (omittedRequiredMaintenance resultingDamage resultingFunctionalFailure : Bool) : Bool :=
  omittedRequiredMaintenance && (resultingDamage || resultingFunctionalFailure)

theorem article12_functional_failure_requires_restoration :
    timelyRestorationRequired true false true = true := by decide

example : timelyRestorationRequired true true false = true := by decide
example : timelyRestorationRequired true false false = false := by decide
example : timelyRestorationRequired false true false = false := by decide
example : requiredMaintenanceMeasuresMet ⟨true, true, true, true, false⟩ = false := by decide

/- 原文
第二十一条　建设项目的建设、勘察、设计、施工、监理、施工图审查等单位违反本条例规定的行为，依照国家规定录入本市建筑市场信用监管系统。
-/

/- 建设项目相关单位违反条例的信用监管记录。建设、勘察、设计、施工、监理和施工图审查是明列单位，其他单位按是否属于条文涵盖单位输入。单位违反本条例时依国家规定录入本市建筑市场信用监管系统。 -/
inductive ProjectEntity where
  | developer
  | survey
  | design
  | construction
  | supervision
  | drawingReview
  | other (covered : Bool)

def creditRecordRequired (entity : ProjectEntity) (violatesRegulation : Bool) : Bool :=
  match entity with
  | .other covered => covered && violatesRegulation
  | _ => violatesRegulation

theorem article21_drawing_review_violation_recorded :
    creditRecordRequired .drawingReview true = true := by decide

example : creditRecordRequired .supervision true = true := by decide
example : creditRecordRequired .design false = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市海绵城市规划建设管理条例»
