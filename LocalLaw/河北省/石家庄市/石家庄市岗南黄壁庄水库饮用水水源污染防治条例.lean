import Std

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-09-25，施行日 2023-09-25
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市岗南黄壁庄水库饮用水水源污染防治条例»

/- 原文
第四条　市人民政府及有关县、区人民政府应当帮助因保护两库饮用水水源水质而关闭、停产（业）的企业，网箱养鱼户做好转产和人员的安置工作。
-/

/- 地方政府协助转产和人员安置。因保护两库饮用水水源水质而关闭或停产停业的企业及网箱养鱼户，适用转产及人员安置的政府协助。 -/
inductive AssistanceRecipient where
  | enterprise (closed suspended : Bool)
  | cageFishFarmer
  | other

def transitionAssistanceRequired (recipient : AssistanceRecipient)
    (affectedByWaterProtection : Bool) : Bool :=
  affectedByWaterProtection &&
    (match recipient with
    | .enterprise closed suspended => closed || suspended
    | .cageFishFarmer => true
    | .other => false)

theorem qualifying_enterprise_needs_water_protection_cause
    (closed suspended protectionCause : Bool)
    (eligible : transitionAssistanceRequired (.enterprise closed suspended) protectionCause = true) :
    protectionCause = true ∧ (closed || suspended) = true := by
  cases protectionCause <;> simp_all [transitionAssistanceRequired]

example : transitionAssistanceRequired (.enterprise false true) true = true := by decide
example : transitionAssistanceRequired (.enterprise false false) true = false := by decide
example : transitionAssistanceRequired .cageFishFarmer true = true := by decide

/- 原文
第二十五条　生态环境主管部门查处违法行为时，发现涉嫌犯罪的，应当向公安机关或检察机关移送。公安机关或检察机关应当对生态环境主管部门移送的案件进行审查，作出立案或不予立案决定。
-/

/- 生态环境主管部门查处时发现涉嫌犯罪的移送义务。生态环境主管部门在查处违法行为时发现涉嫌犯罪，应当移送公安机关或检察机关。 -/
def caseReferralRequired (environmentalAuthority investigatingViolation suspectedCrime : Bool) : Bool :=
  environmentalAuthority && investigatingViolation && suspectedCrime

theorem referral_requires_admin_enforcement_and_suspicion
    (environmentalAuthority investigatingViolation suspectedCrime : Bool)
    (required : caseReferralRequired environmentalAuthority investigatingViolation suspectedCrime = true) :
    investigatingViolation = true ∧ suspectedCrime = true := by
  cases environmentalAuthority <;> cases investigatingViolation <;> cases suspectedCrime <;>
    simp_all [caseReferralRequired]

example : caseReferralRequired true true true = true := by decide
example : caseReferralRequired true true false = false := by decide
example : caseReferralRequired false true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市岗南黄壁庄水库饮用水水源污染防治条例»


/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-09-25，施行日 2023-09-25
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市岗南黄壁庄水库饮用水水源污染防治条例».Extra10

/- 原文
第十条　在两库饮用水水源二级保护区以外以地表分水岭为界，本市行政区域内黄壁庄水库上游滹沱河水系范围为准保护区。
-/

/- 准保护区地理边界。二级保护区以外、地表分水岭内且市域内的黄壁庄水库上游滹沱河水系属准保护区 -/
def waterSourceQuasiProtectionArea (outsideSecondaryZone withinWatershed withinCity upstreamHutuoSystem : Bool) : Bool :=
  outsideSecondaryZone && withinWatershed && withinCity && upstreamHutuoSystem

theorem waterSourceQuasiProtectionAreaBoundary :
    waterSourceQuasiProtectionArea true true true true = true ∧ waterSourceQuasiProtectionArea true true true false = false := by decide

example : waterSourceQuasiProtectionArea true true true true = true := by decide
example : waterSourceQuasiProtectionArea true true true false = false := by decide

/- 原文
第十一条　两库内的水源水质标准按国家地表水环境质量标准中的二类标准执行。
-/

/- 两库水质标准。两库内的水源执行国家地表水环境质量二类标准 -/
def waterQualityClassTwoApplies (insideEitherReservoir drinkingWaterSource : Bool) : Bool :=
  insideEitherReservoir && drinkingWaterSource

theorem waterQualityClassTwoAppliesBoundary :
    waterQualityClassTwoApplies true true = true ∧ waterQualityClassTwoApplies true false = false := by decide

example : waterQualityClassTwoApplies true true = true := by decide
example : waterQualityClassTwoApplies true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市岗南黄壁庄水库饮用水水源污染防治条例».Extra10
