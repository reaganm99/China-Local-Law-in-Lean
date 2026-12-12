import Std

/- 《江苏省促进长三角政务服务“一网通办”规定》
江苏省人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
-/

namespace LocalLaw.«江苏省».«本级».«江苏省促进长三角政务服务“一网通办”规定»

/- 原文
第六条　本省与上海市、浙江省、安徽省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省域、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办：
（一）对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理；
（二）对涉及多个部门、关联性强、办理量大、办理时间相对集中的跨省域办理事项，逐步实现一次申请，高效集成办理；
（三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省域适配政策，推动“免申即享”、“直达快享”。
-/

/- 第二项跨省域事项集成办理。跨省域办理事项同时涉及多个部门、关联性强、办理量大且办理时间相对集中时，逐步实行一次申请、集成办理 -/
def inIntegrationScope (crossProvince multipleDepartments closelyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossProvince && multipleDepartments && closelyRelated && highVolume && concentratedTiming

theorem integration_requires_cross_province
    (multipleDepartments closelyRelated highVolume concentratedTiming : Bool) :
    inIntegrationScope false multipleDepartments closelyRelated highVolume concentratedTiming = false := by
  rfl

example : inIntegrationScope true true true true true = true := by decide
example : inIntegrationScope true true true true false = false := by decide

/- 原文
第十三条　本省在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与上海市、浙江省、安徽省的沟通与协作。
本省与上海市、浙江省、安徽省加强政务服务创新举措的交流互鉴，共同推动先进经验做法在长三角复制推广。
-/

/- 第一款制定文件时的沟通协作。本省制定地方性法规、政府规章、重大政策或地方标准且涉及长三角政务服务一网通办时，应加强与沪浙皖沟通协作 -/
inductive DraftKind where
  | localRegulation
  | governmentRule
  | majorPolicy
  | localStandard
  | other

def requiresRegionalCoordination (kind : DraftKind) (concernsIntegratedServices : Bool) : Bool :=
  match kind with
  | .localRegulation | .governmentRule | .majorPolicy | .localStandard => concernsIntegratedServices
  | .other => false

theorem listed_drafts_require_coordination_when_related
    (kind : DraftKind) (concernsIntegratedServices : Bool) (listed : kind ≠ .other) :
    requiresRegionalCoordination kind concernsIntegratedServices = concernsIntegratedServices := by
  cases kind <;> simp_all [requiresRegionalCoordination]

example : requiresRegionalCoordination .localStandard true = true := by decide
example : requiresRegionalCoordination .majorPolicy false = false := by decide
example : requiresRegionalCoordination .other true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省促进长三角政务服务“一网通办”规定»
