import Std

/- 《呼和浩特市街道办事处工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2023-06-07，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市街道办事处工作条例»

/- 原文
第三十条　街道办事处应当统筹协调驻区单位向居民有序开放文化、体育、生活、养老助残等服务资源，参与社区服务、环境治理、社会治安综合治理等活动；驻区单位应当予以支持。
-/

/- 驻区单位服务资源开放的统筹协调。街道办事处统筹协调驻区单位向居民有序开放服务资源，驻区单位应予支持。这里只处理面向居民开放服务资源的协调事项。 -/
def residentResourceCoordination (localUnitServiceResource residentAccess orderlyOpening : Bool) :
    Bool :=
  localUnitServiceResource && (residentAccess && orderlyOpening)

theorem residentResourceCoordinationIff (serviceResource residents orderly : Bool) :
    residentResourceCoordination serviceResource residents orderly = true ↔
      serviceResource = true ∧ residents = true ∧ orderly = true := by
  cases serviceResource <;> cases residents <;> cases orderly <;> decide

example : residentResourceCoordination true true true = true := by decide
example : residentResourceCoordination true false true = false := by decide

/- 原文
第三十二条　街道办事处应当推进辖区平安建设工作，建立健全辖区维稳、治安、禁毒、安全风险防范工作机制，动员、引导和组织辖区居民、企业事业单位开展治安联防联控联治；及时处置居民委员会反映的突出风险、突出问题，维护辖区安全稳定。
-/

/- 居民委员会反映的突出问题及时处置。街道办事处应当及时处置居民委员会反映的突出问题。这里只处理条文中的突出问题。 -/
def promptHandlingRequired (reportedByResidentsCommittee outstandingProblem : Bool) : Bool :=
  reportedByResidentsCommittee && outstandingProblem

theorem promptHandlingIff (reported outstanding : Bool) :
    promptHandlingRequired reported outstanding = true ↔
      reported = true ∧ outstanding = true := by
  cases reported <;> cases outstanding <;> decide

example : promptHandlingRequired true true = true := by decide
example : promptHandlingRequired false true = false := by decide
example : promptHandlingRequired true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市街道办事处工作条例»
