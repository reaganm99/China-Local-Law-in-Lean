import Std

/- 《西安市献血条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-01-07，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
-/

namespace LocalLaw.«陕西省».«西安市».«西安市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，推动无偿献血事业发展，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《陕西省实施〈中华人民共和国献血法〉办法》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的推动无偿献血和发扬人道主义精神。将立法目的中的推动无偿献血和发扬人道主义精神表示为布尔判定。 -/
def advancesVoluntaryDonationPurpose (promotesVoluntaryDonation : Bool) (promotesHumanitarianism : Bool) : Bool := promotesVoluntaryDonation || promotesHumanitarianism

theorem advancesVoluntaryDonationPurpose_of_condition (promotesVoluntaryDonation : Bool) (promotesHumanitarianism : Bool) (h : promotesVoluntaryDonation = true) : advancesVoluntaryDonationPurpose promotesVoluntaryDonation promotesHumanitarianism = true := by
  simp [advancesVoluntaryDonationPurpose, h]

example : advancesVoluntaryDonationPurpose true false = true := by decide
example : advancesVoluntaryDonationPurpose false false = false := by decide

/- 原文
第五条　卫生健康行政部门是献血工作的行政主管部门，负责监督管理献血工作。
资源规划、财政、人社、城管、公安、交通、教育、文化旅游、民政、数据等有关部门，应当按照各自职责做好献血相关工作。
-/

/- 卫生健康行政部门负责监督管理献血工作。将卫生健康行政部门负责监督管理献血工作表示为布尔判定。 -/
def overseesDonationAdministration (isHealthAuthority : Bool) (donationAdministration : Bool) : Bool := isHealthAuthority && donationAdministration

theorem overseesDonationAdministration_requires_isHealthAuthority (isHealthAuthority : Bool) (donationAdministration : Bool) (h : overseesDonationAdministration isHealthAuthority donationAdministration = true) : isHealthAuthority = true := by
  simp only [overseesDonationAdministration, Bool.and_eq_true] at h
  grind

example : overseesDonationAdministration true true = true := by decide
example : overseesDonationAdministration false true = false := by decide

/- 原文
第十三条　血站是依法设立的采集、提供临床用血的公益性机构，应当遵守法律、法规、规章及有关规定，并做好下列工作：
（一）按照规定的标准和技术规范采血、供血，保证血液质量；
（二）为献血者提供安全、卫生、便利的条件，并依法保护献血者个人信息；
（三）向社会公布采血、用血信息和血液库存预警信息；
（四）为单位、社区组织的献血活动提供服务。
-/

/- 血站依法保护献血者个人信息。将血站依法保护献血者个人信息表示为布尔判定。 -/
def hasDonorPrivacyDuty (isBloodStation : Bool) (holdsDonorInformation : Bool) : Bool := isBloodStation && holdsDonorInformation

theorem hasDonorPrivacyDuty_requires_isBloodStation (isBloodStation : Bool) (holdsDonorInformation : Bool) (h : hasDonorPrivacyDuty isBloodStation holdsDonorInformation = true) : isBloodStation = true := by
  simp only [hasDonorPrivacyDuty, Bool.and_eq_true] at h
  grind

example : hasDonorPrivacyDuty true true = true := by decide
example : hasDonorPrivacyDuty false true = false := by decide

/- 原文
第十八条　在本市献血者自献血之日起，五年内临床用血的，按照献血量五倍免费用血；五年后临床用血的，按照献血量等量免费用血；献血累计一千毫升以上者，本人终身无限量免费用血。
献血者的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女五年内临床用血的，按照献血量等量免费用血；献血量累计一千毫升以上的，终身合计按照献血量等量免费用血。
除临床急救用血外，前两款所列人员在同等条件下，医疗机构应当优先保障其合计按照献血量等量用血。
-/

/- 在本市献血者本人累计献血达到一千毫升时的终身待遇资格。将在本市献血者本人累计献血达到一千毫升时的终身待遇资格表示为布尔判定。 -/
def qualifiesForLifetimeBenefit (donatedLocally : Bool) (atLeastOneThousand : Bool) : Bool := donatedLocally && atLeastOneThousand

theorem qualifiesForLifetimeBenefit_requires_donatedLocally (donatedLocally : Bool) (atLeastOneThousand : Bool) (h : qualifiesForLifetimeBenefit donatedLocally atLeastOneThousand = true) : donatedLocally = true := by
  simp only [qualifiesForLifetimeBenefit, Bool.and_eq_true] at h
  grind

example : qualifiesForLifetimeBenefit true true = true := by decide
example : qualifiesForLifetimeBenefit true false = false := by decide

/- 原文
第十九条　献血者及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在本市临床用血后，凭《无偿献血证》、本人合法有效的身份证明、与献血者有家庭成员关系的有效证明，在具备条件的用血医疗机构直接核销用血费用；无法直接核销或者在本市以外用血的，凭以上证明和医疗机构出具的用血单据等，到颁发《无偿献血证》的采供血机构核销用血费用。
-/

/- 无法直接核销或在市外用血时到发证机构办理核销。将无法直接核销或在市外用血时到发证机构办理核销表示为布尔判定。 -/
def usesIssuingAgencyRoute (cannotSettleDirectly : Bool) (usedOutsideCity : Bool) : Bool := cannotSettleDirectly || usedOutsideCity

theorem usesIssuingAgencyRoute_of_condition (cannotSettleDirectly : Bool) (usedOutsideCity : Bool) (h : usedOutsideCity = true) : usesIssuingAgencyRoute cannotSettleDirectly usedOutsideCity = true := by
  simp [usesIssuingAgencyRoute, h]

example : usesIssuingAgencyRoute false true = true := by decide
example : usesIssuingAgencyRoute false false = false := by decide

/- 原文
第二十三条　违反本条例第十四条第三款、第十五条第二款规定，占用或者拆除献血屋（点）、阻止流动采血车在指定地点停靠、干扰和妨碍流动采血车正常工作，构成违反治安管理行为的，依法给予治安管理处罚。
-/

/- 占用献血屋构成违反治安管理行为时依法给予治安管理处罚。将占用献血屋构成违反治安管理行为时依法给予治安管理处罚表示为布尔判定。 -/
def triggersPublicOrderPenalty (occupiesStation : Bool) (contraryToReferencedProvision : Bool) (publicOrderViolation : Bool) : Bool := occupiesStation && contraryToReferencedProvision && publicOrderViolation

theorem triggersPublicOrderPenalty_requires_occupiesStation (occupiesStation : Bool) (contraryToReferencedProvision : Bool) (publicOrderViolation : Bool) (h : triggersPublicOrderPenalty occupiesStation contraryToReferencedProvision publicOrderViolation = true) : occupiesStation = true := by
  simp only [triggersPublicOrderPenalty, Bool.and_eq_true] at h
  grind

example : triggersPublicOrderPenalty true true true = true := by decide
example : triggersPublicOrderPenalty true true false = false := by decide

/- 原文
第二十五条　违反本条例规定的其他行为，由卫生健康行政部门及其他相关部门依照《中华人民共和国献血法》《陕西省实施〈中华人民共和国献血法〉办法》及有关法律、法规的规定予以处罚。
-/

/- 条例所列其他违法行为适用依法处罚的兜底规定。将条例所列其他违法行为适用依法处罚的兜底规定表示为布尔判定。 -/
def usesResidualPenaltyProvision (violatesOrdinance : Bool) (otherViolation : Bool) : Bool := violatesOrdinance && otherViolation

theorem usesResidualPenaltyProvision_requires_violatesOrdinance (violatesOrdinance : Bool) (otherViolation : Bool) (h : usesResidualPenaltyProvision violatesOrdinance otherViolation = true) : violatesOrdinance = true := by
  simp only [usesResidualPenaltyProvision, Bool.and_eq_true] at h
  grind

example : usesResidualPenaltyProvision true true = true := by decide
example : usesResidualPenaltyProvision true false = false := by decide

/- 原文
第二十七条　香港和澳门特别行政区居民、台湾地区居民、华侨和外籍人员凭有效身份证件在本市献血的，本人及其配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女在本市医疗机构临床用血，参照本条例享受优待。
-/

/- 条文所列人员持有效证件在本市献血且本人在本市医疗机构用血时参照享受优待。将条文所列人员持有效证件在本市献血且本人在本市医疗机构用血时参照享受优待表示为布尔判定。 -/
def qualifiesForReferencedDonorBenefit (listedResident : Bool) (validId : Bool) (localDonation : Bool) (localHospitalUse : Bool) : Bool := listedResident && validId && localDonation && localHospitalUse

theorem qualifiesForReferencedDonorBenefit_requires_listedResident (listedResident : Bool) (validId : Bool) (localDonation : Bool) (localHospitalUse : Bool) (h : qualifiesForReferencedDonorBenefit listedResident validId localDonation localHospitalUse = true) : listedResident = true := by
  simp only [qualifiesForReferencedDonorBenefit, Bool.and_eq_true] at h
  grind

example : qualifiesForReferencedDonorBenefit true true true true = true := by decide
example : qualifiesForReferencedDonorBenefit true false true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市献血条例»
