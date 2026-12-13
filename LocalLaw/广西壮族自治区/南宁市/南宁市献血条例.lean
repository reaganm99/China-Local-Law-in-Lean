import Std

/- 《南宁市献血条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将弘扬人道主义精神所对应的发扬要求与弘扬社会主义核心价值观一并列入目的。 -/
def donationValues (humanitarian coreValues : Bool) : Bool := humanitarian && coreValues

theorem humanitarianGoalAloneInsufficient (h : Bool) : donationValues h false = false := by cases h <;> rfl

example : donationValues true true = true := by decide

example : donationValues true false = false := by decide

/- 原文
第七条　市、县（市）卫生健康主管部门应当会同自然资源部门编制固定采血点布局规划，报同级人民政府批准后纳入控制性详细规划。
卫生健康主管部门应当会同公安、市政园林等部门合理设置流动采血车道路停放点及其指示牌。公安、市政园林等部门应当为采血点及其指示牌的设置和采血车的通行、停放以及献血宣传等活动给予支持。
任何单位和个人不得阻止、干扰流动采血车的正常停放，不得妨碍采血活动的正常开展。采血车在道路停车泊位停放并实施采血活动的，免于支付停车位使用费。
-/

/- 固定采血点布局规划。会同自然资源部门编制的布局规划报同级人民政府批准后纳入控制性详细规划。 -/
def canIncorporateSitePlan (jointlyPrepared approvedByPeerGovernment : Bool) : Bool := jointlyPrepared && approvedByPeerGovernment

theorem planningNeedsGovernmentApproval (p : Bool) : canIncorporateSitePlan p false = false := by cases p <;> rfl

example : canIncorporateSitePlan true true = true := by decide

example : canIncorporateSitePlan true false = false := by decide

/- 原文
第十二条　在本市献血的献血者及其近亲属临床用血的，除医疗急救用血外，医疗机构应当予以优先保障。
-/

/- 供血优先行政资格。对本市献血者及其近亲属的优先资格保留急救用血例外，以既定急救状态为输入。 -/
def donorPriority (localDonation eligibleRelationship emergency : Bool) : Bool := localDonation && eligibleRelationship && !emergency

theorem emergencyOverridesDonorPriority (d r : Bool) : donorPriority d r true = false := by cases d <;> cases r <;> rfl

example : donorPriority true true false = true := by decide

example : donorPriority true true true = false := by decide

/- 原文
第十三条　公民临床用血时只支付用于血液的采集、储存、分离、检验等费用。
献血者临床用血的，免交前款规定的费用。
献血者的近亲属自献血者最近一次献血之日起五年内临床用血的，按照献血者既往献血总量的两倍免交本条第一款规定的费用；五年后临床用血的，按照献血者既往献血总量等量免交本条第一款规定的费用。
献血者的近亲属合计免交的临床用血费用不得超过前款规定用血费用的总和，已免交临床用血费用的献血量不得重复累计。
-/

/- 近亲属费用减免计量。由是否处在最近一次献血起五年内决定近亲属费用减免所对应的额度倍数。 -/
def relativeFeeAllowance (withinFiveYears : Bool) (total : Nat) : Nat := if withinFiveYears then 2 * total else total

theorem withinFiveYearsDoublesAllowance (t : Nat) : relativeFeeAllowance true t = 2 * t := rfl

example : relativeFeeAllowance true 400 = 800 := by decide

example : relativeFeeAllowance false 400 ≠ 800 := by decide

/- 原文
第十四条　献血者及其近亲属在本市临床用血的，用血费用由就诊的医疗机构按照规定减免。
献血者及其近亲属在异地临床用血的，由本市血站办理用血费用报销手续。
-/

/- 费用减免和报销的办理主体。本市就诊由医疗机构减免费用，异地就诊由本市血站办理报销。 -/
inductive FeeHandling | providerReduction | cityStationReimbursement deriving DecidableEq

def feeHandling (localCare : Bool) : FeeHandling := if localCare then .providerReduction else .cityStationReimbursement

theorem outsideCityUsesBloodStation  : feeHandling false = .cityStationReimbursement := rfl

example : feeHandling true = .providerReduction := by decide

example : feeHandling false ≠ .providerReduction := by decide

/- 原文
第二十一条　违反本条例第七条第三款规定，阻止、干扰流动采血车正常停放，妨碍采血活动正常开展，或者收取采血车停车位使用费的，由公安机关等部门责令改正，依法予以处罚。
-/

/- 停车收费的责令改正。对违反第七条第三款收取采血车停车位使用费的情形，公安机关等部门责令改正。 -/
def parkingFeeCorrection (roadSpace collectionInProgress feeCharged : Bool) : Bool := roadSpace && collectionInProgress && feeCharged

theorem improperParkingFeeTriggersCorrection  : parkingFeeCorrection true true true = true := by decide

example : parkingFeeCorrection true true true = true := by decide

example : parkingFeeCorrection true true false = false := by decide

/- 原文
第二十三条　本条例实施前已经献血的，献血者及其近亲属临床用血以及享受相关优待适用本条例。
-/

/- 过渡适用。条例实施前已经献血，献血者及其近亲属享受相关优待适用本条例。 -/
def priorDonationTransition (donatedBefore donor closeRelative : Bool) : Bool := donatedBefore && (donor || closeRelative)

theorem priorDonationCoversCloseRelative  : priorDonationTransition true false true = true := by decide

example : priorDonationTransition true true false = true := by decide

example : priorDonationTransition false true false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市献血条例»
