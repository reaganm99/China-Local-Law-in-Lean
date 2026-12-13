import Std

/- 《河北省技术市场条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
-/

namespace LocalLaw.«河北省».«本级».«河北省技术市场条例»

/- 原文
第十二条　职务技术成果应当依法进行交易，经成果所有权单位允许，方可转让、许可职务技术成果。
法人或者其他组织的工作人员在完成本职工作和不侵犯所在单位技术权益及经济利益的前提下，可以依法转让、许可非职务技术成果，可以利用自己的技术和相关知识在业余时间进行技术开发、技术咨询、技术服务活动。
-/

/- 职务和非职务技术成果交易。职务技术成果的转让、许可须经成果所有权单位允许，非职务技术成果的相应活动须完成本职工作并维护单位技术权益和经济利益，两类均以依法进行为条件 -/
def mayTransferOrLicense (serviceResult lawfully ownerAllows workCompleted
    respectsTechnicalRights respectsEconomicInterests : Bool) : Bool :=
  lawfully && (if serviceResult then ownerAllows
    else workCompleted && respectsTechnicalRights && respectsEconomicInterests)

theorem technicalRightsRequiredForNonServiceTransfer
    (lawfully ownerAllows workCompleted respectsEconomicInterests : Bool) :
    mayTransferOrLicense false lawfully ownerAllows workCompleted false
      respectsEconomicInterests = false := by
  cases lawfully <;> cases workCompleted <;> rfl

example : mayTransferOrLicense true true true false false false = true := rfl
example : mayTransferOrLicense false true false true true true = true := rfl
example : mayTransferOrLicense true true false true true true = false := rfl
example : mayTransferOrLicense false true true true true false = false := rfl

/- 原文
第十六条　技术合同认定登记实行自愿申请原则。
技术合同生效后，当事人可以持技术合同认定登记表、书面的技术合同文本和有关附件，向其纳税所在地的技术合同认定登记机构申请认定登记。
同一技术合同在本省行政区域内只能认定登记一次。
-/

/- 技术合同认定登记。区分自愿提出申请的条件和省内同一合同只能认定登记一次的限制 -/
def mayApplyForContractRegistration (voluntary contractEffective hasForm hasWrittenContract
    hasAttachments atTaxLocation : Bool) : Bool :=
  voluntary && contractEffective && hasForm && hasWrittenContract && hasAttachments &&
    atTaxLocation

def allowsAdditionalRegistration (previousRegistrationsInProvince : Nat) : Bool :=
  previousRegistrationsInProvince == 0

theorem registeredContractCannotRegisterAgain (previousRegistrationsInProvince : Nat)
    (registered : 0 < previousRegistrationsInProvince) :
    allowsAdditionalRegistration previousRegistrationsInProvince = false := by
  cases previousRegistrationsInProvince with
  | zero => exact (Nat.lt_irrefl 0 registered).elim
  | succ n => rfl

example : mayApplyForContractRegistration true true true true true true = true := rfl
example : mayApplyForContractRegistration true true false true true true = false := rfl
example : allowsAdditionalRegistration 0 = true := rfl
example : allowsAdditionalRegistration 1 = false := rfl

end LocalLaw.«河北省».«本级».«河北省技术市场条例»
