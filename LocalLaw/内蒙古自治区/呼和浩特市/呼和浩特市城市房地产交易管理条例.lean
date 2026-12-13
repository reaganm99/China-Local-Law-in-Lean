import Std

/- 《呼和浩特市城市房地产交易管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市房地产交易管理条例»

/- 原文
第九条　具有下列情形之一的房地产，应当按规定办理有关手续后方可转让：
（一）经改建、扩建的房屋，应当先办理权属变更登记；
（二）产权人死亡，其继承人应当先办理权属转移登记；
（三）房屋所有权人委托他人对房屋进行处分，办理不动产登记时，应当与受托人共同到不动产登记机构现场签订授权委托书，但授权委托书经公证的除外；
（四）法律、法规规定的其他情形。
-/

/- 前三项所列转让手续。改建扩建、继承、委托处分分别触发前置手续，经公证的委托书免于现场签订。 -/
def transferProceduresMet (changed transferred delegated changeRegistered successionRegistered jointSigned notarized : Bool) : Bool :=
  (!changed || changeRegistered) && (!transferred || successionRegistered) &&
    (!delegated || (jointSigned || notarized))

theorem notarizedTransferConditions (changed transferred changeRegistered successionRegistered : Bool) :
    transferProceduresMet changed transferred true changeRegistered successionRegistered false true =
      ((!changed || changeRegistered) && (!transferred || successionRegistered)) := by
  simp [transferProceduresMet]

example : transferProceduresMet true true true true true false true = true := by decide
example : transferProceduresMet true false true false false false true = false := by decide

/- 原文
第二十二条　抵押权人对抵押房地产的处分，因下列情况而中止：
（一）抵押权人请求中止的；
（二）抵押人申请愿意并证明能够及时履行债务，并经抵押权人同意的；
（三）发现被拍卖抵押物有权属争议的；
（四）诉讼或者仲裁中的抵押房地产；
（五）其他应当中止的情况。
-/

/- 抵押房地产处分中止。抵押人申请并愿意履行债务、证明能够及时履行、且抵押权人同意时须中止处分。 -/
def suspendDisposition (creditorRequests debtorAppliesWilling demonstratesTimely creditorConsents
    auctionTitleDispute proceedings otherGround : Bool) : Bool :=
  creditorRequests || (debtorAppliesWilling && demonstratesTimely && creditorConsents) ||
    auctionTitleDispute || proceedings || otherGround

theorem noConsentNoSuspension (debtorAppliesWilling demonstratesTimely : Bool) :
    suspendDisposition false debtorAppliesWilling demonstratesTimely false false false false = false := by
  simp [suspendDisposition]

example : suspendDisposition false true true true false false false = true := by decide
example : suspendDisposition false true false true false false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市房地产交易管理条例»
