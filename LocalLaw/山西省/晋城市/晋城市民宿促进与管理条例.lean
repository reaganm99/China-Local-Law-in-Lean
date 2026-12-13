import Std

/- 《晋城市民宿促进与管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市民宿促进与管理条例»

/- 原文
第十七条　市、县（市、区）人民政府在民宿经营证照办理中应当严格落实“属地申报、证照联办、告知承诺制”等工作要求，优化证照办理流程，主动上门为民宿经营者提供便捷、规范的证照办理服务。
-/

/- 民宿经营证照办理。分别核对属地申报、证照联办、告知承诺、流程优化和主动上门服务 -/
def licensingStepsMet (localFiling jointLicensing noticeAndCommitment
    improvedProcess proactiveOnsiteService : Bool) : Bool :=
  localFiling && jointLicensing && noticeAndCommitment &&
    improvedProcess && proactiveOnsiteService

theorem onsite_service_required (onsite : Bool) :
    licensingStepsMet true true true true onsite = onsite := rfl

example : licensingStepsMet true true true true true = true := rfl
example : licensingStepsMet true true true true false = false := rfl

/- 原文
第二十六条　民宿经营者应当加强卫生管理，保持环境卫生整洁，公共用品用具要一客一换一消毒，一次性用品用具要一客一换；直接为顾客服务的人员应当持有效健康证明。
-/

/- 民宿用品用具更换要求。公共用品用具逐客更换并消毒，一次性用品用具逐客更换 -/
def guestSupplyHygiene (sharedReplaced sharedDisinfected disposableReplaced : Bool) : Bool :=
  sharedReplaced && sharedDisinfected && disposableReplaced

theorem shared_items_also_need_disinfection (disinfected : Bool) :
    guestSupplyHygiene true disinfected true = disinfected := by
  cases disinfected <;> rfl

example : guestSupplyHygiene true true true = true := rfl
example : guestSupplyHygiene true false true = false := rfl

end LocalLaw.«山西省».«晋城市».«晋城市民宿促进与管理条例»
