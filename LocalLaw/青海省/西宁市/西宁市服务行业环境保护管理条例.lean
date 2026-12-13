import Std

/- 《西宁市服务行业环境保护管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市服务行业环境保护管理条例»

/- 原文
第二条　凡在本市市区内从事服务行业的有固定经营场所的单位和个体经营者及政府相关部门，均须遵守本条例。
-/

/- 城区内经营单位或个体经营者适用范围中的服务行业及固定经营场所条件。城区内经营单位或个体经营者适用范围中的服务行业及固定经营场所条件以原文明示的两项条件合取判定。 -/
def serviceOperatorInScope (urbanServiceOperator hasFixedPremises : Bool) : Bool :=
  urbanServiceOperator && hasFixedPremises

theorem serviceOperatorInScopeCharacterization (urbanServiceOperator hasFixedPremises : Bool) :
    serviceOperatorInScope urbanServiceOperator hasFixedPremises = true ↔ urbanServiceOperator = true ∧ hasFixedPremises = true := by
  cases urbanServiceOperator <;> cases hasFixedPremises <;> decide

example : serviceOperatorInScope true true = true := by decide
example : serviceOperatorInScope true false = false := by decide

/- 原文
第十三条　严格控制在距离居民住宅楼、医院、学校、机关等建筑物集中区域十五米范围内新设产生油烟、噪声、恶臭、异味、振动的服务项目。
在前款规定的区域内，确需设立产生油烟、噪声、恶臭、异味、振动的服务项目的，建设单位应当采取公告、召开听证会等形式征求项目所在地周边有关单位和公众的意见，在办理环境影响评价审批手续时，应当同时附上对周边有关单位和公众的意见采纳或者不采纳的说明。
-/

/- 在十五米范围内确需新设列明扰民项目的建设单位应征求周边意见。在十五米范围内确需新设列明扰民项目的建设单位应征求周边意见按原文规定的数值、条件或责任类型判定。 -/
def neighborConsultationRequired (distance : Nat) (necessaryListedProject : Bool) : Bool :=
  decide (distance ≤ 15) && necessaryListedProject

theorem neighborConsultationRequiredRule (distance : Nat) : neighborConsultationRequired distance true = decide (distance ≤ 15) := by
  simp [neighborConsultationRequired]

example : neighborConsultationRequired 15 true = true := by decide
example : neighborConsultationRequired 16 true = false := by decide

/- 原文
第二十条　生态环境主管部门依照本条例的规定，组织对污染源的监测，做好环境整治规划，查处污染事故，处理污染投诉，并协调有关部门对服务行业的环境保护实施监督管理。
-/

/- 生态环境主管部门在本条下处理污染事故和投诉。生态环境主管部门在本条下处理污染事故和投诉以原文明示的两项条件合取判定。 -/
def environmentalResponseDuties (pollutionIncidentsInvestigated pollutionComplaintsHandled : Bool) : Bool :=
  pollutionIncidentsInvestigated && pollutionComplaintsHandled

theorem environmentalResponseDutiesCharacterization (pollutionIncidentsInvestigated pollutionComplaintsHandled : Bool) :
    environmentalResponseDuties pollutionIncidentsInvestigated pollutionComplaintsHandled = true ↔ pollutionIncidentsInvestigated = true ∧ pollutionComplaintsHandled = true := by
  cases pollutionIncidentsInvestigated <;> cases pollutionComplaintsHandled <;> decide

example : environmentalResponseDuties true true = true := by decide
example : environmentalResponseDuties true false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市服务行业环境保护管理条例»
