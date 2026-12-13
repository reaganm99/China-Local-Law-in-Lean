import Std

/- 《山南市文化旅游融合发展促进条例》
山南市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市文化旅游融合发展促进条例»

/- 原文
第十一条　新建、改建、扩建文化旅游项目、公共文化设施和旅游基础设施，应当严格遵守有关法律、法规的规定，符合资源、生态保护和文物安全的要求，尊重和维护当地传统文化和习俗，合理利用文化旅游资源，维护资源的区域整体性、文化代表性和地域特殊性，并考虑军事设施保护的需要。
任何单位和个人都有保护文化旅游资源和设施的义务。
-/

/- 文化旅游保护义务及建设通用要求。单位和个人均应保护文化旅游资源和设施。建设项目应符合生态保护要求并维护当地传统文化和习俗。 -/
inductive ProtectionSubject where
  | organization | individual | outsideScope
inductive ConstructionWork where
  | newBuild | modification | expansion

def resourceAndFacilityDuty : ProtectionSubject → Bool × Bool
  | .organization | .individual => (true, true)
  | .outsideScope => (false, false)

def constructionProtectionRequirements (_ : ConstructionWork) : Bool × Bool :=
  (true, true)

theorem individualProtectionAndConstructionRequirements (work : ConstructionWork) :
    resourceAndFacilityDuty .individual = (true, true) ∧
      constructionProtectionRequirements work = (true, true) := ⟨rfl, rfl⟩

example : resourceAndFacilityDuty .organization = (true, true) := rfl
example : resourceAndFacilityDuty .outsideScope ≠ (true, true) := by decide

end LocalLaw.«西藏自治区».«山南市».«山南市文化旅游融合发展促进条例»
