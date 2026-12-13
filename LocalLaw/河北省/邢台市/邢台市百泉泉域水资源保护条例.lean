import Std

/- 《邢台市百泉泉域水资源保护条例》
邢台市人民代表大会常务委员会 · 索引公布日 2025-06-11，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市百泉泉域水资源保护条例»

/- 原文
第五条　市和有关县级人民政府相关部门按照职责做好下列百泉泉域水资源保护工作：
（一）水行政主管部门负责对百泉泉域水资源实施监督管理；
（二）生态环境主管部门负责对百泉泉域保护范围内的水污染防治实施统一监督管理并做好农业面源污染防治监督指导工作；
（三）自然资源和规划主管部门负责对百泉泉域保护范围内的建设项目用地和矿产资源开发利用实施监督管理；
（四）农业农村主管部门负责对百泉泉域保护范围内的绿色农业技术推广和畜禽养殖废弃物综合利用进行指导和服务；
（五）林业草原主管部门负责对百泉泉域保护范围内水源地水源涵养林、护岸林的规划和建设实施监督管理；
（六）环境卫生等主管部门负责指导百泉泉域保护范围内的城乡生活垃圾收集、转运工作。
住房城乡建设、城市管理、生态环境等主管部门按照职责分工，组织开展城镇、乡村污水管网建设和运维服务。
市和有关县级人民政府发展改革、财政、公安、交通运输、文化和旅游、卫生健康等主管部门按照职责分工，负责百泉泉域水资源保护的有关工作。
-/

/- 第一款第一、二项部门职责。区分水资源监督管理、水污染防治统一监督管理、农业面源污染防治监督指导 -/
inductive SelectedDuty where
  | waterResourceOversight
  | pollutionPreventionOversight
  | agriculturalPollutionGuidance
  deriving DecidableEq

inductive SelectedDepartment where
  | waterAdministration
  | ecologicalEnvironment
  deriving DecidableEq

def responsibleDepartment : SelectedDuty → SelectedDepartment
  | .waterResourceOversight => .waterAdministration
  | .pollutionPreventionOversight | .agriculturalPollutionGuidance => .ecologicalEnvironment

theorem waterAndEnvironmentAssignments (duty : SelectedDuty) :
    responsibleDepartment duty = .ecologicalEnvironment ↔
      duty = .pollutionPreventionOversight ∨ duty = .agriculturalPollutionGuidance := by
  cases duty <;> decide

example : responsibleDepartment .agriculturalPollutionGuidance = .ecologicalEnvironment := by decide
example : responsibleDepartment .waterResourceOversight ≠ .ecologicalEnvironment := by decide

/- 原文
第三十三条　直接从百泉泉域保护范围的地下或者排泄区取用水资源的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向取水许可审批机关申请领取取水许可证。法律、法规另有规定的情形除外。
取得取水许可证的单位和个人，应当按照批准的年度取水计划取水并缴纳水资源税。
-/

/- 第一款取水许可申请条件。单位或个人直接从保护范围的地下或排泄区取水，且无法律法规另有规定时，应申请取水许可证 -/
def waterPermitApplicationRequired
    (protectedArea direct underground dischargeArea statutoryException : Bool) : Bool :=
  protectedArea && direct && (underground || dischargeArea) && !statutoryException

theorem permitApplicationConditions
    (area direct underground discharge exception : Bool) :
    waterPermitApplicationRequired area direct underground discharge exception = true ↔
      area = true ∧ direct = true ∧ (underground = true ∨ discharge = true) ∧
        exception = false := by
  cases area <;> cases direct <;> cases underground <;> cases discharge <;> cases exception <;> decide

example : waterPermitApplicationRequired true true false true false = true := by decide
example : waterPermitApplicationRequired true true true false true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市百泉泉域水资源保护条例»
