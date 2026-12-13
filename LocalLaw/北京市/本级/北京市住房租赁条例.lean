import Std

/-
《北京市住房租赁条例》 · 2022年5月25日北京市第十五届人民代表大会常务委员会第三十九次会议通过
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
-/

namespace LocalLaw.«北京市».«住房租赁»

/- 原文 · 第十五条
第十五条　出租人应当自住房租赁合同订立之日起三十日内按照规定到租赁住房所在地的区住房和城乡建设或者房屋主管部门办理住房租赁登记备案；登记备案内容发生变更的，出租人应当自变更之日起三十日内办理变更手续。
出租人应当自住房租赁合同订立之日起三个工作日内，到住房所在地的流动人口基层管理服务机构或者通过公安机关指定的信息系统办理出租登记，填报租赁住房信息和出租人、承租人以及其他实际居住人员信息等内容；居住人员发生变更的，出租人应当自变更之日起二个工作日内办理变更登记手续。
-/

/-- 第十五条规定的四项手续。线上签约的另行出租登记豁免见第十七条。 -/
inductive FilingEvent where
  | contractFiling
  | filingChange
  | initialRentalRegistration
  | residentChange

/-- 前两项以日计，后两项以工作日计。各自从条文规定的事件起算。 -/
def filingDeadline (event : FilingEvent) : Nat :=
  match event with
  | .contractFiling | .filingChange => 30
  | .initialRentalRegistration => 3
  | .residentChange => 2

def withinFilingDeadline (event : FilingEvent) (elapsed : Nat) : Prop :=
  elapsed ≤ filingDeadline event

theorem thirdWorkingDayDistinguishesRegistrations :
    withinFilingDeadline .initialRentalRegistration 3 ∧
    ¬ withinFilingDeadline .residentChange 3 := by
  simp [withinFilingDeadline, filingDeadline]

example : withinFilingDeadline .residentChange 2 := by
  simp [withinFilingDeadline, filingDeadline]
example : withinFilingDeadline .contractFiling 30 ∧
    ¬ withinFilingDeadline .filingChange 31 := by
  simp [withinFilingDeadline, filingDeadline]

/- 原文 · 第十七条
第十七条　鼓励出租人、承租人通过市住房和城乡建设部门建立的住房租赁管理服务平台完成住房租赁合同在线签约，自动提交登记备案。通过平台完成在线签约的，平台将签约信息同步向公安机关共享，出租人不需要另行办理出租登记。
-/

/-- 对第十五条初次出租登记义务适用第十七条豁免。完成指定平台在线签约触发豁免。 -/
def separateRentalRegistrationRequired (completedPlatformSigning : Bool) : Prop :=
  completedPlatformSigning = false

theorem platformSigningWaivesSeparateRegistration (completedPlatformSigning : Bool) :
    ¬ separateRentalRegistrationRequired completedPlatformSigning ↔
      completedPlatformSigning = true := by
  cases completedPlatformSigning <;> simp [separateRentalRegistrationRequired]

example : separateRentalRegistrationRequired false := rfl
example : ¬ separateRentalRegistrationRequired true := by
  simp [separateRentalRegistrationRequired]

/- 原文 · 第三十六条（全文，建模第四款）
第三十六条　住房租赁企业向承租人收取的押金一般不得超过一个月租金，并按照规定通过第三方专用账户托管。
住房租赁企业向承租人单次收取租金的数额一般不得超过三个月租金，超收的租金应当纳入监管。
押金托管和租金监管的具体规定由市住房和城乡建设部门制定。
住房租赁合同期满或者解除的，除抵扣租金、违约金以及其他费用外，住房租赁企业应当自承租人返还住房后三个工作日内向承租人退还剩余押金、租金。
-/

/-- 合同期满或解除、已返还住房且法定抵扣后有剩余款项时，退还义务触发。 -/
def balanceRefundRequired (expired terminated homeReturned hasBalance : Prop) : Prop :=
  (expired ∨ terminated) ∧ homeReturned ∧ hasBalance

def withinBalanceRefundDeadline (workingDaysSinceReturn : Nat) : Prop :=
  workingDaysSinceReturn ≤ 3

theorem refundDeadlineIncludesThirdWorkingDay (workingDaysSinceReturn : Nat) :
    withinBalanceRefundDeadline workingDaysSinceReturn ↔ workingDaysSinceReturn < 4 := by
  unfold withinBalanceRefundDeadline
  omega

example : balanceRefundRequired False True True True ∧ withinBalanceRefundDeadline 3 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]
example : ¬ balanceRefundRequired True False False True ∧
    ¬ withinBalanceRefundDeadline 4 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]

/- 原文 · 第四十六条（全文，建模第二款）
第四十六条　房地产经纪机构提供中介服务收取的佣金一般不得超过一个月租金。
住房租赁合同期满，出租人和承租人续订或者重新签订住房租赁合同的，房地产经纪机构不得再次收取佣金。
-/

def repeatCommissionProhibited (expired renewed signedAgain : Prop) : Prop :=
  expired ∧ (renewed ∨ signedAgain)

theorem expiredContractRepeatCommission (expired renewed signedAgain : Prop) (h : expired) :
    repeatCommissionProhibited expired renewed signedAgain ↔ renewed ∨ signedAgain := by
  simp [repeatCommissionProhibited, h]

example : repeatCommissionProhibited True True False := by simp [repeatCommissionProhibited]
example : repeatCommissionProhibited True False True := by simp [repeatCommissionProhibited]
example : ¬ repeatCommissionProhibited True False False := by simp [repeatCommissionProhibited]

/- 原文 · 第五十二条
第五十二条　对两年内因违法发布房源信息、推荐房源受到三次以上行政处罚，或者在停业整顿期间的信息发布者，互联网信息平台应当采取一定期限内限制其信息发布等必要措施，保障消费者权益。
-/

/-- 处罚次数仅计相关发布者在两年内因违法发布房源信息、推荐房源所受行政处罚。 -/
def platformMeasuresRequired (qualifyingPenalties : Nat) (underRectification : Prop) : Prop :=
  3 ≤ qualifyingPenalties ∨ underRectification

theorem platformMeasureThreshold (qualifyingPenalties : Nat) (underRectification : Prop)
    (h : ¬ underRectification) :
    platformMeasuresRequired qualifyingPenalties underRectification ↔ 3 ≤ qualifyingPenalties := by
  simp [platformMeasuresRequired, h]

example : platformMeasuresRequired 3 False := by simp [platformMeasuresRequired]
example : ¬ platformMeasuresRequired 2 False := by simp [platformMeasuresRequired]
example : platformMeasuresRequired 0 True := by simp [platformMeasuresRequired]

/- 原文 · 第二十七条
第二十七条　住房租赁企业应当自领取营业执照之日起三十日内向所在地的区住房和城乡建设或者房屋主管部门备案。
-/

/-- 1 号「自领取营业执照之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft27 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue27 (elapsed : Nat) :
    ((∃ r : Int, daysLeft27 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft27] <;> omega

example : (daysLeft27 1 false 29, daysLeft27 1 false 30, daysLeft27 1 false 31, daysLeft27 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第四十条
第四十条　房地产经纪机构应当自领取营业执照之日起三十日内向所在地的区住房和城乡建设或者房屋主管部门备案。
-/

/-- 1 号「自领取营业执照之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft40 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue40 (elapsed : Nat) :
    ((∃ r : Int, daysLeft40 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft40] <;> omega

example : (daysLeft40 1 false 29, daysLeft40 1 false 30, daysLeft40 1 false 31, daysLeft40 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«住房租赁»


/- 《北京市住房租赁条例》
北京市人民代表大会常务委员会 · 索引公布日 2022-05-25，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
-/

namespace LocalLaw.«北京市».«本级».«北京市住房租赁条例».Extra28

/- 原文
第二十八条　住房租赁企业承租他人住房履行承租人义务、享受承租人权利，向他人转租住房履行出租人义务、享受出租人权利。
-/

/- 住房租赁企业承租转租权利义务。自他人承租时作为承租人，向他人转租时作为出租人 -/
def housingRentalEnterpriseDualCapacity (housingRentalEnterprise leasesFromOwner tenantStatus subleasesToOthers landlordStatus : Bool) : Bool :=
  housingRentalEnterprise && ((leasesFromOwner && tenantStatus) || (subleasesToOthers && landlordStatus))

theorem housingRentalEnterpriseDualCapacityBoundary :
    housingRentalEnterpriseDualCapacity true true true true true = true ∧ housingRentalEnterpriseDualCapacity false true true true true = false := by decide

example : housingRentalEnterpriseDualCapacity true true true true true = true := by decide
example : housingRentalEnterpriseDualCapacity false true true true true = false := by decide

/- 原文
第四十七条　房地产经纪机构通过住房租赁管理服务平台完成其提供服务而签订的住房租赁合同，自动提交登记备案。
-/

/- 租赁合同自动登记备案条件。经纪机构服务促成的租赁合同通过管理服务平台完成后自动备案 -/
def intermediatedLeaseAutomaticFiling (realEstateBroker leaseContractFromBrokerage completedViaRentalServicePlatform : Bool) : Bool :=
  realEstateBroker && leaseContractFromBrokerage && completedViaRentalServicePlatform

theorem intermediatedLeaseAutomaticFilingBoundary :
    intermediatedLeaseAutomaticFiling true true true = true ∧ intermediatedLeaseAutomaticFiling true true false = false := by decide

example : intermediatedLeaseAutomaticFiling true true true = true := by decide
example : intermediatedLeaseAutomaticFiling true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市住房租赁条例».Extra28
