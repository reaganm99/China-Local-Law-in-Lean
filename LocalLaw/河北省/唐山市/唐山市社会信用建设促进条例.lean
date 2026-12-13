import Std

/- 《唐山市社会信用建设促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市社会信用建设促进条例»

/- 原文
第三十六条　市场主体在办理适用信用承诺制的行政许可事项时作出的公开承诺，其履行情况应当纳入信用记录并作为事中事后监督管理的重要依据。
-/

/- 市场主体公开信用承诺的履行情况。市场主体办理适用信用承诺制的行政许可时作出的公开承诺，其履行情况须纳入信用记录并作为事中事后监督管理的重要依据 -/
def publicPledgeCompliance
    (creditPledgeLicensing publicPledge recorded oversightBasis : Bool) : Bool :=
  !(creditPledgeLicensing && publicPledge) || (recorded && oversightBasis)

theorem publicPledgeRecording_requiresOversightUse (recorded : Bool) :
    publicPledgeCompliance true true recorded false = false := by
  simp [publicPledgeCompliance]

example : publicPledgeCompliance true true true true = true := by decide
example : publicPledgeCompliance true true false true = false := by decide

/- 原文
第五十条　失信行为情节轻微、信用主体及时纠正且未造成危害后果的，不予实施失信惩戒。失信行为是初次实施且危害后果轻微、信用主体及时纠正的，可以不予实施失信惩戒。
-/

/- 不予实施失信惩戒的两种情形。情节轻微、及时纠正且无危害后果的，必须不予惩戒。初次实施、危害后果轻微且及时纠正的，可以不予惩戒 -/
def mandatoryExemption (minorConduct correctedPromptly noHarm : Bool) : Bool :=
  minorConduct && correctedPromptly && noHarm

def discretionaryExemption (firstOffense minorHarm correctedPromptly : Bool) : Bool :=
  firstOffense && minorHarm && correctedPromptly

theorem bothExemptions_requireTimelyCorrection
    (minorConduct noHarm firstOffense minorHarm : Bool) :
    mandatoryExemption minorConduct false noHarm = false ∧
      discretionaryExemption firstOffense minorHarm false = false := by
  simp [mandatoryExemption, discretionaryExemption]

example : mandatoryExemption true true true = true := by decide
example : mandatoryExemption true true false = false := by decide
example : discretionaryExemption true true true = true := by decide
example : discretionaryExemption false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市社会信用建设促进条例»


/- 《唐山市社会信用建设促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市社会信用建设促进条例».Extra35

/- 原文
第三十五条　加强与人民群众生命财产安全直接相关领域的信用监管。对生态环境、食品药品、工程质量、安全生产、养老托幼、城市运行安全等领域的严重违法失信行为，依法严格实施联合惩戒。
-/

/- 严重失信联合惩戒。涉及生命财产安全的相关领域加强监管；在所列领域发生严重违法失信时依法严格实施联合惩戒。 -/
def seriousCreditViolationResponse (relatedCoveredField seriousUnlawfulDishonesty jointSanctionsAppliedLawfully : Bool) : Bool :=
  !(relatedCoveredField && seriousUnlawfulDishonesty) || (jointSanctionsAppliedLawfully)
theorem seriousCreditViolationResponseRequired (jointSanctionsAppliedLawfully : Bool) :
    seriousCreditViolationResponse true true jointSanctionsAppliedLawfully = true ↔ jointSanctionsAppliedLawfully = true := by
  simp [seriousCreditViolationResponse]
example : seriousCreditViolationResponse true true true = true := by decide
example : seriousCreditViolationResponse true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市社会信用建设促进条例».Extra35
