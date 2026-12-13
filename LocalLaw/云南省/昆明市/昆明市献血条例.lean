import Std

/- 《昆明市献血条例》
昆明市人民代表大会常务委员会 · 索引公布日 2018-06-04，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市献血条例»

/- 原文
第一条　为了保证医疗临床用血的需要和安全，保障无偿献血工作健康发展，弘扬人道主义精神，根据《中华人民共和国献血法》以及相关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将保障无偿献血工作健康发展和弘扬人道主义列为目的 -/
def donationPolicyPurpose (supportVoluntaryDonation promoteHumanitarianism : Bool) : Bool :=
  supportVoluntaryDonation && promoteHumanitarianism

theorem donationPolicyPurposeRequiresSupportvoluntarydonation (supportVoluntaryDonation promoteHumanitarianism : Bool)
    (h : donationPolicyPurpose supportVoluntaryDonation promoteHumanitarianism = true) : supportVoluntaryDonation = true := by
  simp [donationPolicyPurpose, Bool.and_eq_true] at h
  exact h.1

example : donationPolicyPurpose true true = true := by decide
example : donationPolicyPurpose true false = false := by decide

/- 原文
第十一条　县（市、区）人民政府和开发（度假）区管委会负责组织实施献血计划。
未完成年度献血相关工作的单位和社区，不予推荐申报文明单位、文明社区评选。
-/

/- 文明单位和文明社区推荐。单位和社区未完成年度献血相关工作时不予推荐申报 -/
def nominationCompliance (annualWorkIncomplete nominationWithheld : Bool) : Bool :=
  !annualWorkIncomplete || nominationWithheld

theorem nominationComplianceWhenTriggered (nominationWithheld : Bool)
    (h : nominationCompliance true nominationWithheld = true) : nominationWithheld = true := by
  simpa [nominationCompliance] using h

example : nominationCompliance true true = true := by decide
example : nominationCompliance true false = false := by decide
example : nominationCompliance false false = true := by decide

/- 原文
第十四条　发生临床用血供应紧张、突发事件需要应急用血，或者因可预见的重大事件需要紧急备血时，卫生行政管理部门应当按照应急保障机制，启动应急预案。
-/

/- 预案启动程序。可预见的重大事件需要紧急备血时启动应急预案 -/
def emergencyPlanCompliance (foreseeableEventRequiresReserve planActivated : Bool) : Bool :=
  !foreseeableEventRequiresReserve || planActivated

theorem emergencyPlanComplianceWhenTriggered (planActivated : Bool)
    (h : emergencyPlanCompliance true planActivated = true) : planActivated = true := by
  simpa [emergencyPlanCompliance] using h

example : emergencyPlanCompliance true true = true := by decide
example : emergencyPlanCompliance true false = false := by decide
example : emergencyPlanCompliance false false = true := by decide

/- 原文
第十七条　献血者献血后，由血站依法颁发《无偿献血证》。
-/

/- 献血凭证。献血后由血站依法颁发无偿献血证 -/
def certificateCompliance (donationCompleted certificateIssuedByBloodCenter : Bool) : Bool :=
  !donationCompleted || certificateIssuedByBloodCenter

theorem certificateComplianceWhenTriggered (certificateIssuedByBloodCenter : Bool)
    (h : certificateCompliance true certificateIssuedByBloodCenter = true) : certificateIssuedByBloodCenter = true := by
  simpa [certificateCompliance] using h

example : certificateCompliance true true = true := by decide
example : certificateCompliance true false = false := by decide
example : certificateCompliance false false = true := by decide

/- 原文
第十九条　公民临床用血时，应当按照国家规定交付血液采集、储存、分离、检验等临床用血费用。
献血者及其配偶和直系亲属可以按照下列规定免交临床用血费用。全血每200毫升按1次计算，机采血小板每1个治疗单位按1次计算：
（一）献血满5次的，本人终生免交临床用血费用；
（二）献血不足5次的，自献血之日起5年内按照献血量的三倍本人免交临床用血费用；超过5年的，本人免交与献血量等量的临床用血费用；
（三）献血者的配偶和直系亲属可以免交与献血量等量的临床用血费用。
-/

/- 本人费用减免第一项。献血满五次的本人享有终生减免 -/
def lifetimeExemption (donationCount : Nat) : Bool :=
  decide (5 ≤ donationCount)

theorem fewerThanFiveIneligible (donationCount : Nat)
    (h : donationCount < 5) : lifetimeExemption donationCount = false := by
  simp [lifetimeExemption, Nat.not_le.mpr h]

example : lifetimeExemption 5 = true := by decide
example : lifetimeExemption 4 = false := by decide

/- 原文
第二十三条　荣获国家无偿献血奉献奖的献血者和无偿献血志愿服务终身荣誉奖的志愿者，享受下列"三优四免一补"待遇：
（一）同等条件下优先提供就业岗位，优先推荐就业，优先保障子女入托、入学；
（二）免费游览政府投资主办的公园、旅游风景区等场所；免交公立医疗机构普通门诊诊查费，享受优先诊疗；享受每年一次由用血医疗机构提供的基本项目免费健康体检；免费乘坐城市轨道交通和公共汽车；
（三）对符合条件的灵活就业人员给予相应社保补贴。
-/

/- 公共交通待遇。获得该条所列荣誉的献血者或志愿者享受免费乘坐城市轨道交通和公共汽车待遇 -/
def transitBenefitCompliance (eligibleAwardRecipient freeUrbanTransitProvided : Bool) : Bool :=
  !eligibleAwardRecipient || freeUrbanTransitProvided

theorem transitBenefitComplianceWhenTriggered (freeUrbanTransitProvided : Bool)
    (h : transitBenefitCompliance true freeUrbanTransitProvided = true) : freeUrbanTransitProvided = true := by
  simpa [transitBenefitCompliance] using h

example : transitBenefitCompliance true true = true := by decide
example : transitBenefitCompliance true false = false := by decide
example : transitBenefitCompliance false false = true := by decide

/- 原文
第二十五条　市人民政府对未完成年度献血计划的县（市、区）人民政府、开发（度假）区管委会给予通报批评；对未按照本条例履行职责的相关部门和单位给予通报批评。
-/

/- 年度计划通报批评。相关政府或管委会未完成年度计划时市政府给予通报批评 -/
def annualPlanNotice (localAuthorityMissedAnnualPlan municipalCriticismIssued : Bool) : Bool :=
  !localAuthorityMissedAnnualPlan || municipalCriticismIssued

theorem annualPlanNoticeWhenTriggered (municipalCriticismIssued : Bool)
    (h : annualPlanNotice true municipalCriticismIssued = true) : municipalCriticismIssued = true := by
  simpa [annualPlanNotice] using h

example : annualPlanNotice true true = true := by decide
example : annualPlanNotice true false = false := by decide
example : annualPlanNotice false false = true := by decide

end LocalLaw.«云南省».«昆明市».«昆明市献血条例»
