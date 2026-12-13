import Std

/- 《山西省见义勇为人员保护和奖励条例》
山西省人民代表大会常务委员会 · 索引公布日 2006-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
-/

namespace LocalLaw.«山西省».«本级».«山西省见义勇为人员保护和奖励条例»

/- 原文
第九条　公民实施见义勇为行为后，任何单位和个人都可以向见义勇为发生地县（市、区）人民政府确定的主管部门申报，申报时应当提供有关情况;本人及其亲属或者所在单位、居民委员会、村民委员会申报的，应当提供事迹材料和有关证明材料。
-/

/- 见义勇为申报的材料要求。一般申报须提供有关情况，本人、亲属、所在单位、居民委员会和村民委员会申报时还须提供事迹材料和有关证明材料 -/
def declarationMaterials (specifiedApplicant circumstances account evidence : Prop) : Prop :=
  circumstances ∧ (specifiedApplicant → account ∧ evidence)

theorem specifiedApplicantMustProvideBoth {specifiedApplicant circumstances account evidence : Prop}
    (h : declarationMaterials specifiedApplicant circumstances account evidence)
    (hs : specifiedApplicant) : account ∧ evidence :=
  h.2 hs

example : declarationMaterials False True False False := by
  simp [declarationMaterials]
example : declarationMaterials True True True True := by
  simp [declarationMaterials]
example : ¬ declarationMaterials True True True False := by
  simp [declarationMaterials]

/- 原文
第二十五条　奖励见义勇为人员应当公开进行，但被奖励人员要求保密或者依法需要保密的除外。
-/

/- 奖励公开进行的义务及例外。奖励原则上应公开进行，但被奖励人员要求保密或依法需要保密时适用例外 -/
def publicRewardRequired (recipientRequestsSecrecy legalSecrecyRequired : Prop) : Prop :=
  ¬ recipientRequestsSecrecy ∧ ¬ legalSecrecyRequired

theorem confidentialityExceptionRemovesPublicityDuty {recipientRequestsSecrecy legalSecrecyRequired : Prop}
    (h : recipientRequestsSecrecy ∨ legalSecrecyRequired) :
    ¬ publicRewardRequired recipientRequestsSecrecy legalSecrecyRequired := by
  intro duty
  exact h.elim duty.1 duty.2

example : publicRewardRequired False False := by
  simp [publicRewardRequired]
example : ¬ publicRewardRequired True False := by
  simp [publicRewardRequired]
example : ¬ publicRewardRequired False True := by
  simp [publicRewardRequired]

end LocalLaw.«山西省».«本级».«山西省见义勇为人员保护和奖励条例»
