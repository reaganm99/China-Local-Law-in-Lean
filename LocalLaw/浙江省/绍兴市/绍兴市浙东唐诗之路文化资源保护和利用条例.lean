import Std

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2023-04-24，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市浙东唐诗之路文化资源保护和利用条例»

/- 原文
第四条　市、县（市、区）人民政府对本行政区域内的浙东唐诗之路文化资源保护利用负责，统筹制定保护利用政策，协调解决保护利用重大问题，保障保护利用所需经费，将浙东唐诗之路文化资源保护利用工作纳入国民经济和社会发展规划纲要。
乡镇人民政府、街道办事处做好浙东唐诗之路文化资源保护利用相关工作，村（居）民委员会予以协助。
-/

/- 市县政府的本辖区保护利用工作。市、县（市、区）政府对本行政区域内相关资源负责，统筹政策、协调重大问题、保障经费并将工作纳入发展规划纲要 -/
structure ProtectionUseWork where
  coordinatesPolicy : Bool
  addressesMajorIssues : Bool
  securesFunding : Bool
  includedInDevelopmentOutline : Bool

def fulfillsLocalGovernmentWork (work : ProtectionUseWork) : Bool :=
  work.coordinatesPolicy && work.addressesMajorIssues && work.securesFunding &&
    work.includedInDevelopmentOutline

theorem fundingAloneDoesNotFulfillDuties (work : ProtectionUseWork)
    (outsideOutline : work.includedInDevelopmentOutline = false) :
    fulfillsLocalGovernmentWork work = false := by
  simp [fulfillsLocalGovernmentWork, outsideOutline]

example : fulfillsLocalGovernmentWork ⟨true, true, true, true⟩ = true := by decide
example : fulfillsLocalGovernmentWork ⟨false, false, true, false⟩ = false := by decide

/- 原文
第十九条　市、县（市、区）人民政府鼓励和支持单位、个人依法将利用浙东唐诗之路文化资源形成的成果注册商标、申报地理标志、登记著作权。
-/

/- 文化资源利用成果的知识产权支持范围。市、县（市、区）人民政府鼓励和支持单位、个人对利用相关文化资源形成的成果依法注册商标、申报地理标志或登记著作权 -/
inductive IPAction where
  | registerTrademark | applyForGeographicalIndication | registerCopyright | other
  deriving DecidableEq

def coveredIPAction (fromProtectedCulturalResources lawful : Bool) (action : IPAction) : Bool :=
  fromProtectedCulturalResources && lawful &&
    match action with
    | .registerTrademark | .applyForGeographicalIndication | .registerCopyright => true
    | .other => false

theorem lawfulCopyrightRegistrationWithinScope (fromResources lawful : Bool) :
    coveredIPAction fromResources lawful .registerCopyright = (fromResources && lawful) := by
  simp [coveredIPAction]

example : coveredIPAction true true .applyForGeographicalIndication = true := by decide
example : coveredIPAction false true .registerTrademark = false := by decide
example : coveredIPAction true true .other = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市浙东唐诗之路文化资源保护和利用条例»
