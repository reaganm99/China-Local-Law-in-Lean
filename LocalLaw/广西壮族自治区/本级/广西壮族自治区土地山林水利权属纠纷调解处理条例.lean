import Std

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地山林水利权属纠纷调解处理条例»

/- 原文
第十四条　土地山林水利权属纠纷当事人达成和解协议的，应当制作和解协议书，和解协议书自各方当事人签名、盖章或者按指印后生效。
土地山林水利权属纠纷经人民调解、行政调解达成调解协议的，应当制作调解协议书。调解协议书自各方当事人签名、盖章或者按指印，调解员签名并加盖调解组织印章之日起生效。
经人民调解委员会调解达成调解协议后，权属纠纷当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
-/

/- 第十四条第二款关于人民调解、行政调解协议书的生效手续。各方当事人须完成签名、盖章或按指印之一，调解员还须签名并加盖调解组织印章。 -/
def partyConfirmed (signed sealed fingerprinted : Bool) : Bool :=
  signed || sealed || fingerprinted

def mediationAgreementFormalities (partiesConfirmed : List Bool)
    (mediatorSigned organizationSeal : Bool) : Bool :=
  partiesConfirmed.all id && mediatorSigned && organizationSeal

theorem mediationAgreementRequiresOrganizationSeal
    (partiesConfirmed : List Bool) (mediatorSigned : Bool) :
    mediationAgreementFormalities partiesConfirmed mediatorSigned false = false := by
  simp [mediationAgreementFormalities]

example : mediationAgreementFormalities
    [partyConfirmed true false false, partyConfirmed false false true] true true = true := by
  decide
example : mediationAgreementFormalities
    [partyConfirmed true false false, partyConfirmed false false false] true true = false := by
  decide
example : mediationAgreementFormalities [true, true] true false = false := by decide

/- 原文
第二十一条　土地、山林和水利工程权属纠纷申请提交后，处理机关发现不符合第十九条、第二十条规定的，应当在收到申请材料后的五日内告知申请人补正。
补正通知应当载明需要补正的事项和合理的补正期限，无正当理由逾期不补正的，视为申请人放弃申请。
-/

/- 第二十一条关于补正通知及逾期不补正。申请不符合第十九条或第二十条时，应在五日内告知补正；无正当理由且逾期不补正的视为放弃申请。 -/
def correctionNoticeTimely (article19Compliant article20Compliant notified : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  !(article19Compliant && article20Compliant) && notified && decide (daysSinceReceipt ≤ 5)

def deemedApplicationAbandoned (deadlineElapsed corrected justified : Bool) : Bool :=
  deadlineElapsed && !corrected && !justified

theorem justifiedDelayIsNotDeemedAbandonment :
    deemedApplicationAbandoned true false true = false := by decide

example : correctionNoticeTimely true false true 5 = true := by decide
example : correctionNoticeTimely false true true 6 = false := by decide
example : deemedApplicationAbandoned true false false = true := by decide
example : deemedApplicationAbandoned true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区土地山林水利权属纠纷调解处理条例»
