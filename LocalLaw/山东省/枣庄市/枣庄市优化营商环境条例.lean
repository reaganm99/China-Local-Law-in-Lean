import Std

/- 《枣庄市优化营商环境条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2025-03-25，施行日 2025-03-25
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市优化营商环境条例»

/- 原文
第十二条　实行公共资源交易目录清单管理，交易目录、规则、结果、监管和信用等信息应当公开透明，市场主体有权获取信息，平等参与交易活动。
加强公共资源交易综合管理，强化一标一评、标后评估和交易绩效评估等事中事后监管。完善公共资源电子交易平台，推进公共资源交易全流程电子化，推广以电子保函等非现金形式提交投标保证金和履约保证金，降低市场主体交易成本，提高交易效率。
-/

/- 公共资源交易信息公开。交易目录、规则、结果、监管和信用信息均应公开透明 -/
def transactionDisclosure (directory rules results oversight credit : Bool) : Bool :=
  directory && rules && results && oversight && credit

theorem transactionDisclosureRequiresOversight (directory rules results credit : Bool) :
    transactionDisclosure directory rules results false credit = false := by
  simp [transactionDisclosure]

example : transactionDisclosure true true true true true = true := by decide
example : transactionDisclosure true true true true false = false := by decide

/- 原文
第二十五条　优化市场主体退出流程，推进涉企注销登记业务协同，实现办理进度和结果实时共享。探索建立营业执照与许可证同步注销机制，构建便捷高效的市场退出制度。
-/

/- 涉企注销登记信息共享。办理进度及办理结果均应实时共享 -/
def enterpriseExitSharing (progressRealtime resultRealtime : Bool) : Bool :=
  progressRealtime && resultRealtime

theorem enterpriseExitRequiresResultSharing (progressRealtime : Bool) :
    enterpriseExitSharing progressRealtime false = false := by
  simp [enterpriseExitSharing]

example : enterpriseExitSharing true true = true := by decide
example : enterpriseExitSharing false true = false := by decide

/- 原文
第四十条　市、区（市）优化营商环境主管部门或者机构应当组织实施政务服务“好差评”制度，对政务服务质量进行评价，健全评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用。
-/

/- 政务服务评价工作机制。政务服务好差评工作机制应覆盖评价、反馈、整改和监督 -/
def serviceEvaluationMechanism (evaluation feedback rectification oversight : Bool) : Bool :=
  evaluation && feedback && rectification && oversight

theorem serviceEvaluationRequiresRectification (evaluation feedback oversight : Bool) :
    serviceEvaluationMechanism evaluation feedback false oversight = false := by
  simp [serviceEvaluationMechanism]

example : serviceEvaluationMechanism true true true true = true := by decide
example : serviceEvaluationMechanism true false true true = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市优化营商环境条例»


/- 《枣庄市优化营商环境条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2025-03-25，施行日 2025-03-25
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市优化营商环境条例».Extra21

/- 原文
第二十一条　在开发区、工业园区等重点区域，合理设置教育、医疗、养老、托幼、人才公寓、职工公寓、公共交通、停车场等设施，提高公共服务水平。
-/

/- 重点区域内公共服务设施的合理设置。开发区、工业园区等重点区域应合理设置条文列举的各类设施及其他适用设施，以提高公共服务水平。 -/
inductive Area where
  | developmentZone | industrialPark | otherPriorityArea | outsidePriorityArea

inductive Facility where
  | education | medicalCare | elderCare | childcare | talentApartments
  | employeeApartments | transit | parking | other (covered : Bool)

def coveredFacility : Facility → Bool
  | .other covered => covered
  | _ => true

def reasonablePlacementRequirement (area : Area) (facility : Facility) : Bool :=
  match area with
  | .outsidePriorityArea => false
  | _ => coveredFacility facility

theorem industrialParkTransitIsCovered :
    reasonablePlacementRequirement .industrialPark .transit = true := by decide

example : reasonablePlacementRequirement .developmentZone .parking = true := by decide
example : reasonablePlacementRequirement .otherPriorityArea .elderCare = true := by decide
example : reasonablePlacementRequirement .outsidePriorityArea .parking = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市优化营商环境条例».Extra21
