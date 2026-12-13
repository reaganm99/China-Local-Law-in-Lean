import Std

/- 《毕节市献血条例》
毕节市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-10
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《贵州省献血条例》及有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。并列编码临床用血供需与安全、健康保障、人道主义和核心价值观。 -/
def donationObjectives (supply safety health humanitarian values : Bool) : Bool := supply && safety && health && humanitarian && values
theorem donationObjectivesRule : donationObjectives true true true true true = true := by decide
example : donationObjectives true true true true true = true := by decide
example : donationObjectives true false true true true = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内献血、采血、供血、用血、输血等活动及其管理工作。
-/

/- 地域和事项适用。在市域内且属于列举活动或其管理时适用条例。 -/
def donationScope (withinCity listedActivity relatedManagement : Bool) : Bool := withinCity && (listedActivity || relatedManagement)
theorem donationScopeRule : donationScope true false true = true := by decide
example : donationScope true false true = true := by decide
example : donationScope false true true = false := by decide

/- 原文
第八条　市、县级人民政府卫生行政主管部门监督管理本行政区域内的献血工作，确保血液质量及用血安全。
市、县级人民政府的献血办公室具体负责本行政区域内献血计划的实施及献血的组织、动员等日常管理工作。
各级红十字会依法参与、推动献血工作。
-/

/- 行政主管职责。市或县级献血办公室负责计划实施、组织动员的日常管理。 -/
def donationOfficeDuty (cityOffice countyOffice dailyManagement : Bool) : Bool := (cityOffice || countyOffice) && dailyManagement
theorem donationOfficeDutyRule : donationOfficeDuty false true true = true := by decide
example : donationOfficeDuty false true true = true := by decide
example : donationOfficeDuty true false false = false := by decide

/- 原文
第九条　国家机关、军队、社会团体、企业事业单位、村（居）民委员会，应当动员和组织本单位或者本居住区的健康适龄公民无偿献血。
现役军人献血的动员和组织办法，按照军队有关规定执行。
-/

/- 组织动员。列举单位动员和组织本单位或本居住区健康适龄公民，现役军人适用军队规定。 -/
def ordinaryMobilization (listedUnit affiliated healthyEligible activeDuty : Bool) : Bool := listedUnit && affiliated && healthyEligible && !activeDuty
theorem ordinaryMobilizationRule : ordinaryMobilization true true true false = true := by decide
example : ordinaryMobilization true true true false = true := by decide
example : ordinaryMobilization true true true true = false := by decide

/- 原文
第十五条　享受优惠用血者临床用血后，凭无偿献血证、造血干细胞捐献者荣誉证书、献血者和用血者有效身份证件、亲属关系有效证明及医院收费票据、用血清单、居民基本医疗保险住院结算单、住院费用清单等在用血医疗机构或采供血机构办理报销临床用血费用。
-/

/- 临床用血费用报销办理机关。已临床用血的优惠用血者持所需材料可在用血医疗机构或采供血机构办理。 -/
def reimbursementVenue (eligible used documents usingInstitution bloodInstitution : Bool) : Bool := eligible && used && documents && (usingInstitution || bloodInstitution)
theorem reimbursementVenueRule : reimbursementVenue true true true false true = true := by decide
example : reimbursementVenue true true true false true = true := by decide
example : reimbursementVenue true true false true false = false := by decide

/- 原文
第十六条　临床用血费用主要用于血液采集、储存、分离、检验等工作，结余部分可以用于血站建设、采供血设备、耗材购置费用。
-/

/- 结余费用用途。结余可以用于血站建设、采供血设备或耗材购置。 -/
def surplusUse (surplus construction equipment consumables : Bool) : Bool := surplus && (construction || equipment || consumables)
theorem surplusUseRule : surplusUse true false true false = true := by decide
example : surplusUse true false true false = true := by decide
example : surplusUse false true true true = false := by decide

/- 原文
第十八条　医疗机构应当制定临床用血计划，制定年度用血计划，建立用血申请、审批、评价和公示制度，定期开展对医务人员的相关培训，加强临床用血管理，不得浪费和滥用血液。
医疗机构应当使用由卫生行政主管部门指定的血站提供的血液，结合临床用血需要自行储存适量血液，做到科学、合理、计划用血，积极推行成分输血，指导择期手术的患者自身储血，不得浪费和滥用血液。
医疗机构之间临床用血可以按照规定在保障安全基础上相互调节余缺，流转情况报市中心血站备案。
-/

/- 用血流转备案。医疗机构之间发生临床用血流转，应报市中心血站备案。 -/
def transferFiling (clinicalTransfer centralBloodStation : Bool) : Bool := clinicalTransfer && centralBloodStation
theorem transferFilingRule : transferFiling true true = true := by decide
example : transferFiling true true = true := by decide
example : transferFiling true false = false := by decide

/- 原文
第十九条　符合下列情形之一的，县级以上人民政府、红十字会可以按照国家和省的有关规定给予表彰和奖励：
（一）公民无偿献血量累计1000毫升以上或者捐献造血干细胞一次以上的；
（二）在献血宣传、教育、组织动员以及采供血、临床用血工作中成绩显著的单位和个人；
（三）对献血事业捐赠或者作出特殊贡献的单位和个人；
（四）以其他形式为推动无偿献血事业作出突出贡献的。
-/

/- 表彰适格情形。抽象表示四项表彰事由中的任一项，具体表彰仍依有关规定。 -/
def awardGround (donorCriteria notableWork specialContribution otherOutstanding : Bool) : Bool := donorCriteria || notableWork || specialContribution || otherOutstanding
theorem awardGroundRule : awardGround false false false true = true := by decide
example : awardGround false false false true = true := by decide
example : awardGround false false false false = false := by decide

/- 原文
第二十条　献血者献血后，中心血站、中心血库应当依法颁发《无偿献血证》或建立献血者《电子献血证》，发给献血宣传品。
公民无偿献血、捐献造血干细胞的，每次可以享受3天休假，有关单位可以给予误餐、交通费等补贴，具体标准由市人民政府制定。
-/

/- 献血证明及宣传品。献血后应颁发纸质证明或建立电子证明，并发给宣传品。 -/
def certificateAction (paper electronic materials : Bool) : Bool := (paper || electronic) && materials
theorem certificateActionRule : certificateAction false true true = true := by decide
example : certificateAction false true true = true := by decide
example : certificateAction true false false = false := by decide

/- 原文
第二十一条　在本市获得市级及以上无偿献血奉献奖、无偿捐献造血干细胞奖、无偿献血志愿服务奖的个人，可以凭相关证件在本市辖区内免费游览旅游景区等场所，到公立医疗机构就诊免交挂号费，免费乘坐城市公交。
-/

/- 获奖个人优待地域与凭证。在本市获得符合种类和级别的奖励者可持证在本市享受列举待遇。 -/
def localAwardBenefit (awardInCity eligibleAward credentials benefitInCity : Bool) : Bool := awardInCity && eligibleAward && credentials && benefitInCity
theorem localAwardBenefitRule : localAwardBenefit true true true true = true := by decide
example : localAwardBenefit true true true true = true := by decide
example : localAwardBenefit true true true false = false := by decide

/- 原文
第二十二条　本市大中专院校学生参加无偿献血或者成功捐献造血干细胞的，由市人民政府制定奖励办法给予奖励。
-/

/- 大中专院校学生奖励。本市大中专院校学生参加无偿献血或成功捐献造血干细胞者适用市政府制定的奖励办法。 -/
def studentReward (localStudent donation successfulStemCellDonation : Bool) : Bool := localStudent && (donation || successfulStemCellDonation)
theorem studentRewardRule : studentReward true false true = true := by decide
example : studentReward true false true = true := by decide
example : studentReward false true false = false := by decide

/- 原文
第二十四条　使用虚假证明文件骗取无偿献血奖励和优惠待遇的，由原批准机关撤销相关荣誉、收回证书，追回其所获奖励及相关经济利益，并依法追究相关单位和个人的责任。
-/

/- 骗取奖励和优待。使用虚假证明骗取奖励、优待时由原批准机关负责撤销与追回。 -/
def fraudRecovery (falseDocuments obtainedBenefit originalAuthority : Bool) : Bool := falseDocuments && obtainedBenefit && originalAuthority
theorem fraudRecoveryRule : fraudRecovery true true true = true := by decide
example : fraudRecovery true true true = true := by decide
example : fraudRecovery true true false = false := by decide

/- 原文
第二十五条　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def donationDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem donationDisciplineRule : donationDiscipline true false true = true := by decide
example : donationDiscipline true false true = true := by decide
example : donationDiscipline true true true = false := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市献血条例»


/- 《毕节市献血条例》
毕节市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-10
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市献血条例».Extra13

/- 原文
第十三条　献血者献全血每次采集血液量一般为200毫升、300毫升，最多不得超过400毫升，两次采集间隔期不少于6个月。
捐献造血干细胞者，一次按捐献全血400毫升计算。
成分血的献血量、献血间隔时间按照国家有关规定执行。
-/

/- 行政折算规则。捐献造血干细胞的一次按捐献全血四百毫升计算 -/
def equivalentWholeBloodCredit (stemCellDonationCount : Nat) : Nat :=
  400 * stemCellDonationCount

theorem stemCellDonationAccountingBoundary :
    equivalentWholeBloodCredit 1 = 400 ∧ equivalentWholeBloodCredit 0 = 0 := by decide

example : equivalentWholeBloodCredit 2 = 800 := by decide
example : equivalentWholeBloodCredit 1 ≠ 399 := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市献血条例».Extra13
