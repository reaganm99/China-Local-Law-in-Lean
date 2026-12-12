import Std

/- 《广东省商事登记条例》
广东省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2019-11-29
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
-/

namespace LocalLaw.«广东省».«本级».«广东省商事登记条例»

/- 原文
第九条　合伙企业的登记事项包括名称、经营场所、执行事务合伙人、经营范围、合伙企业类型、合伙人姓名或者名称及住所、承担责任方式。\
合伙协议约定合伙期限的，登记事项还包括合伙期限。\
执行事务合伙人是法人或者其他组织的，登记事项还应当包括法人或者其他组织委派的代表。\
-/

/- 合伙企业附加登记事项。协议约定期限时登记期限，法人或其他组织执行事务时登记委派代表。 -/
def partnershipAdditionalItems (agreedTerm organizationPartner termRecorded representativeRecorded : Bool) : Bool :=
  (!agreedTerm || termRecorded) && (!organizationPartner || representativeRecorded)

theorem partnershipBothAdditionalItems (t r : Bool) :
    partnershipAdditionalItems true true t r = (t && r) := by
  rfl

example : partnershipAdditionalItems true true true true = true := by decide
example : partnershipAdditionalItems true true true false = false := by decide
example : partnershipAdditionalItems false true false true = true := by decide

/- 原文
第四十七条　登记机关准予设立登记的，应当出具准予设立登记通知书，核发营业执照；准予变更登记的，应当出具准予变更登记通知书，换发营业执照；准予注销登记的，应当出具准予注销登记通知书，收缴营业执照。\
登记机关不予登记的，应当出具登记驳回通知书，说明不予登记的理由，并告知申请人享有依法申请行政复议或者提起行政诉讼的权利。\
申请人自登记机关通知领取营业执照之日起超过六个月未领取营业执照的，视为撤回登记申请。\
-/

/- 营业执照逾期未领取。通知领取后超过六个月且仍未领取营业执照，视为撤回登记申请。 -/
def deemedWithdrawal (monthsSinceNotice : Rat) (collected : Bool) : Bool :=
  decide (6 < monthsSinceNotice) && !collected

theorem noDeemedWithdrawalAtSixMonths (collected : Bool) :
    deemedWithdrawal 6 collected = false := by
  cases collected <;> decide

example : deemedWithdrawal 7 false = true := by decide
example : deemedWithdrawal 7 true = false := by decide

end LocalLaw.«广东省».«本级».«广东省商事登记条例»
