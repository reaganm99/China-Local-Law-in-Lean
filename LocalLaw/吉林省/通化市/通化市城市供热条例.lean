import Std

/- 《通化市城市供热条例》
通化市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
-/

namespace LocalLaw.«吉林省».«通化市».«通化市城市供热条例»

/- 原文
第二十九条　用户逾期未缴纳热费的，热经营企业应当向用户发出催缴通知，用户收到催缴通知后在规定期限内仍未缴纳的，热经营企业在不损害其他用户用热权益的情况下，可以根据供热合同约定，对其采取暂缓供热或者停止供热措施。
-/

/- 热费催缴及暂缓或停止供热条件。用户逾期未缴费时应发催缴通知。收到通知后规定期限内仍未缴费，且不损害其他用户用热权益的，可依供热合同约定暂缓或停止供热。 -/
def requiresHeatFeeNotice (overdueUnpaid : Bool) : Bool := overdueUnpaid

def mayWithholdHeatForNonpayment
    (overdueUnpaid noticeReceived unpaidAfterNoticeDeadline harmsOtherUsers contractAllows : Bool) :
    Bool :=
  overdueUnpaid && noticeReceived && unpaidAfterNoticeDeadline && !harmsOtherUsers && contractAllows

theorem harmToOtherUsersBarsInterruption (overdue notified unpaid allowed : Bool) :
    mayWithholdHeatForNonpayment overdue notified unpaid true allowed = false := by
  simp [mayWithholdHeatForNonpayment]

example : mayWithholdHeatForNonpayment true true true false true = true := rfl
example : mayWithholdHeatForNonpayment true false true false true = false := rfl
example : mayWithholdHeatForNonpayment true true true true true = false := rfl

end LocalLaw.«吉林省».«通化市».«通化市城市供热条例»
