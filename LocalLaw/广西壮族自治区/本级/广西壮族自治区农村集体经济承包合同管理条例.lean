import Std

/- 《广西壮族自治区农村集体经济承包合同管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村集体经济承包合同管理条例»

/- 原文
第十三条　耕地、山岭、草原、荒地、滩涂、水面等自然资源的承包人在承包期内死亡的，其继承人可以继续承包，但应当在承包人死亡之日起六个月内以书面形式向发包方提出。逾期不提出继续承包的，发包方有权收回发包的自然资源、资产。
-/

/- 自然资源承包的继承。承包期内死亡时，继承人应在死亡之日起六个月内向发包方书面提出续包。 -/
def heirContinuation (deathDuringTerm heir written toIssuer withinSixMonths : Bool) : Bool :=
  deathDuringTerm && heir && written && toIssuer && withinSixMonths

theorem heirContinuation_deadline (withinSixMonths : Bool) :
    heirContinuation true true true true withinSixMonths = withinSixMonths := rfl

example : heirContinuation true true true true true = true := rfl
example : heirContinuation true true false true true = false := rfl
example : heirContinuation true true true true false = false := rfl

/- 原文
第十九条　当事人一方要求变更或者解除承包合同的，必须以书面形式通知对方。对方应当在接到通知之日起三十日内予以书面答复，逾期不答复的，视为同意。当事人另有约定的除外。
当事人双方协商，同意变更或者解除承包合同的，必须签订书面协议，经双方签字或者盖章后生效。
变更或者解除承包合同的书面协议，应当于合同变更或者解除之日起一个月内报乡（镇）农村经济经营管理机构备案。法律、法规规定应当办理批准、登记等手续的，从其规定。
-/

/- 变更或解除承包合同的书面通知。对方收到书面通知之日起三十日内未答复的，默认视为同意，但当事人另有约定的除外。 -/
def deemedConsent (writtenReceived deadlineExpired noReply otherAgreement : Bool) : Bool :=
  writtenReceived && deadlineExpired && noReply && !otherAgreement

theorem deemedConsent_excludedByAgreement (writtenReceived deadlineExpired noReply : Bool) :
    deemedConsent writtenReceived deadlineExpired noReply true = false := by
  simp [deemedConsent]

example : deemedConsent true true true false = true := rfl
example : deemedConsent true false true false = false := rfl
example : deemedConsent true true true true = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村集体经济承包合同管理条例»
