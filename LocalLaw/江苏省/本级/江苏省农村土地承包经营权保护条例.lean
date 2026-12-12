import Std

/- 《江苏省农村土地承包经营权保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农村土地承包经营权保护条例»

/- 原文
第十三条　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的，发包方不得收回其原承包地。
因结婚男方到女方家落户的，适用前款规定。
-/

/- 第十三条。承包期内，结婚后在新居住地未取得承包地，或者离婚、丧偶后仍在原居住地生活或在新居住地未取得承包地，触发原承包地不得收回规则。规定适用的妇女及因结婚到女方家落户的男方纳入主体范围 -/
inductive HouseholdChange where
  | marriage
  | divorceOrWidowhood
  deriving DecidableEq

def originalLandProtected (inTerm coveredPerson : Bool) (change : HouseholdChange)
    (livesAtOriginalResidence obtainedLandAtNewResidence : Bool) : Bool :=
  inTerm && coveredPerson && (match change with
    | .marriage => !obtainedLandAtNewResidence
    | .divorceOrWidowhood => livesAtOriginalResidence || !obtainedLandAtNewResidence)

theorem originalLandProtectedAfterSeparationAtOriginalResidence (obtained : Bool) :
    originalLandProtected true true .divorceOrWidowhood true obtained = true := rfl

example : originalLandProtected true true .marriage false false = true := by decide
example : originalLandProtected true true .divorceOrWidowhood false true = false := by decide
example : originalLandProtected false true .divorceOrWidowhood true false = false := by decide

/- 原文
第三十四条　确有生活困难的农户发生土地承包经营纠纷需要代理的，可以向其住所地的法律援助机构申请法律援助，有关的法律援助机构应当依法为其提供法律援助。
对确有生活困难的农村土地承包纠纷案件当事人，人民法院、农村土地承包仲裁委员会应当根据其申请，缓收、减收或者免收案件受理费和其他诉讼、仲裁费用。
-/

/- 第三十四条。确有生活困难的农户因土地承包经营纠纷需要代理的，可向住所地法律援助机构申请。确有生活困难的农村土地承包纠纷当事人提出申请时，法院或仲裁委员会应缓收、减收或免收案件受理费及其他相关费用 -/
def mayApplyForLandDisputeLegalAid (farmingHousehold financialHardship
    landContractDispute needsRepresentation : Bool) : Bool :=
  farmingHousehold && financialHardship && landContractDispute && needsRepresentation

def mustDeferReduceOrWaiveLandDisputeFees (ruralLandContractDisputeParty
    financialHardship requested : Bool) : Bool :=
  ruralLandContractDisputeParty && financialHardship && requested

theorem feeAccommodationForHardshipPartyRequiresApplication (requested : Bool) :
    mustDeferReduceOrWaiveLandDisputeFees true true requested = requested := rfl

example : mayApplyForLandDisputeLegalAid true true true true = true := by decide
example : mayApplyForLandDisputeLegalAid true true true false = false := by decide
example : mustDeferReduceOrWaiveLandDisputeFees true true true = true := by decide
example : mustDeferReduceOrWaiveLandDisputeFees true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省农村土地承包经营权保护条例»
