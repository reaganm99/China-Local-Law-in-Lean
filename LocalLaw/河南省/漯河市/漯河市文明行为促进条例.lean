import Std

/- 《漯河市文明行为促进条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市文明行为促进条例»

/- 原文
第三十条　车站、商场、医院等公共场所应当设置独立的母婴室，配建方便安全的适应老年人、残障人士和儿童等需要的设施。
-/

/- 车站、商场、医院等公共场所的配套设施。公共场所应设置独立母婴室，配建方便安全并适应老年人、残障人士和儿童等需要的设施。 -/
def publicVenueFacilitiesMet (independentNursingRoom convenient safe
    forOlderPeople forDisabledPeople forChildren forOtherUsers : Bool) : Bool :=
  independentNursingRoom && convenient && safe && forOlderPeople &&
    forDisabledPeople && forChildren && forOtherUsers

theorem publicVenueFacilitiesComplete (independentRoom : Bool) :
    publicVenueFacilitiesMet independentRoom true true true true true true =
      independentRoom := by
  cases independentRoom <;> rfl

example : publicVenueFacilitiesMet true true true true true true true = true := by decide
example : publicVenueFacilitiesMet true true true true false true true = false := by decide

/- 原文
第三十七条　违反本条例规定应当受到罚款处罚，违法行为人可以向拟实施处罚的行政主管部门申请参加社会服务，经主管部门同意并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。
-/

/- 应受罚款处罚的行为人以社会服务申请裁量。经拟实施处罚的行政主管部门同意且完成相应社会服务，可以依法从轻、减轻或者免予处罚。 -/
def eligibleForServiceBasedLeniency (fineApplicable appliedToPenalizingAuthority
    authorityConsented serviceCompleted : Bool) : Bool :=
  fineApplicable && appliedToPenalizingAuthority && authorityConsented && serviceCompleted

theorem serviceCompletionRequired (completed : Bool) :
    eligibleForServiceBasedLeniency true true true completed = completed := by
  rfl

example : eligibleForServiceBasedLeniency true true true true = true := by decide
example : eligibleForServiceBasedLeniency true true false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市文明行为促进条例»


/- 《漯河市文明行为促进条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市文明行为促进条例».Extra3

/- 原文
第三条　文明行为促进工作在党委统一领导下，政府组织推进、部门各负其责、社会共同参与，形成共建、共治、共享的长效机制。
-/

/- 文明行为促进工作长期机制的参与和职责结构。四项安排共同构成条文要求的长效机制，即党委统一领导、政府组织推进、部门各负其责和社会共同参与。 -/
def sharedPromotionStructure (partyLeadership governmentOrganization
    departmentDuties publicParticipation : Bool) : Bool :=
  partyLeadership && governmentOrganization && departmentDuties && publicParticipation

theorem organizationAndDepartmentDutiesRequired {p g d s : Bool}
    (h : sharedPromotionStructure p g d s = true) : g = true ∧ d = true := by
  cases p <;> cases g <;> cases d <;> cases s <;>
    simp_all [sharedPromotionStructure]

example : sharedPromotionStructure true true true true = true := by decide
example : sharedPromotionStructure true true false true = false := by decide
example : sharedPromotionStructure true false true true = false := by decide

/- 原文
第三十一条　公共图书馆、博物馆、文化馆（站）、科技馆、美术馆等公共文化场所向公众免费开放或者实行优惠。
-/

/- 公共文化场所向公众开放的免费或优惠要求。公共图书馆、博物馆、文化馆（站）、科技馆、美术馆等公共文化场所适用。建模以场所属于公共文化场所为适用事实，并保留免费开放和实行优惠的任择关系。 -/
def culturalVenueAccessRequirement (publicCulturalVenue freePublicAccess
    preferentialPublicAccess : Bool) : Bool :=
  !publicCulturalVenue || freePublicAccess || preferentialPublicAccess

theorem coveredVenueWithoutEitherOptionFails :
    culturalVenueAccessRequirement true false false = false := by decide

example : culturalVenueAccessRequirement true true false = true := by decide
example : culturalVenueAccessRequirement true false true = true := by decide
example : culturalVenueAccessRequirement true false false = false := by decide
example : culturalVenueAccessRequirement false false false = true := by decide

end LocalLaw.«河南省».«漯河市».«漯河市文明行为促进条例».Extra3
