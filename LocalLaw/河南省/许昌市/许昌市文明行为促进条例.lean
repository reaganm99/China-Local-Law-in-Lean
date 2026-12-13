import Std

/- 《许昌市文明行为促进条例》
许昌市人民代表大会常务委员会 · 索引公布日 2025-08-14，施行日 2025-08-14
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市文明行为促进条例»

/- 原文
第十四条　公民应当文明上网、理性表达，积极传播正能量，自觉维护网络安全和秩序，抵制网络谣言和不良信息，不得散布他人隐私，不得利用网络从事侵害他人名誉的活动。
-/

/- 公民网络文明行为。把积极行为要求与隐私、名誉两项禁止行为纳入同一条文的符合性判断。 -/
structure OnlineConduct where
  civilUse : Bool
  rationalExpression : Bool
  spreadsPositiveInformation : Bool
  maintainsSafetyAndOrder : Bool
  resistsRumorsAndHarmfulInformation : Bool
  disclosesOthersPrivacy : Bool
  infringesOthersReputation : Bool

def compliesWithOnlineConduct (conduct : OnlineConduct) : Prop :=
  (conduct.civilUse = true ∧ conduct.rationalExpression = true ∧
    conduct.spreadsPositiveInformation = true ∧ conduct.maintainsSafetyAndOrder = true ∧
    conduct.resistsRumorsAndHarmfulInformation = true) ∧
  conduct.disclosesOthersPrivacy = false ∧ conduct.infringesOthersReputation = false

theorem complianceProtectsPrivacyAndReputation (conduct : OnlineConduct)
    (compliance : compliesWithOnlineConduct conduct) :
    conduct.disclosesOthersPrivacy = false ∧ conduct.infringesOthersReputation = false :=
  compliance.2

example : compliesWithOnlineConduct ⟨true, true, true, true, true, false, false⟩ := by
  unfold compliesWithOnlineConduct
  decide

example : ¬ compliesWithOnlineConduct ⟨true, true, true, true, true, true, false⟩ := by
  unfold compliesWithOnlineConduct
  decide

end LocalLaw.«河南省».«许昌市».«许昌市文明行为促进条例»


/- 《许昌市文明行为促进条例》
许昌市人民代表大会常务委员会 · 索引公布日 2025-08-14，施行日 2025-08-14
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市文明行为促进条例».Extra21

/- 原文
第二十一条　鼓励无偿献血和自愿捐献造血干细胞、器官组织、遗体。
-/

/- 无偿献血和自愿捐献的鼓励范围。条文鼓励无偿献血以及自愿捐献造血干细胞、器官组织或遗体 -/
def voluntaryDonationEncouraged (bloodDonation unpaid voluntary stemCellDonation organOrTissueDonation bodyDonation : Bool) : Bool :=
  (bloodDonation && unpaid) || (voluntary && (stemCellDonation || organOrTissueDonation || bodyDonation))

theorem voluntaryDonationEncouragedBoundary :
    voluntaryDonationEncouraged true true true true true true = true ∧ voluntaryDonationEncouraged true false false true true true = false := by decide

example : voluntaryDonationEncouraged true true true true true true = true := by decide
example : voluntaryDonationEncouraged true false false true true true = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市文明行为促进条例».Extra21
