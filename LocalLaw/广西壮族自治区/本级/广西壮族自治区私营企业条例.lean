import Std

/- 《广西壮族自治区私营企业条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区私营企业条例»

/- 原文
第十二条　私营企业的生产经营权益受法律保护，禁止任何组织和个人向私营企业摊派。
对不出具财政部门统一印（监）制票据的收费和罚款，私营企业有权拒绝，并向有关行政主管部门举报。
-/

/- 收费、罚款未出具财政部门统一印（监）制票据。收费或罚款未出具该类票据时，私营企业可以拒绝并向有关行政主管部门举报。 -/
inductive CollectionKind where
  | charge | fine | other

def refusalAndReportingAvailable (kind : CollectionKind)
    (uniformFiscalTicketIssued : Bool) : Bool :=
  match kind with
  | .charge | .fine => !uniformFiscalTicketIssued
  | .other => false

theorem chargeWithoutTicketAllowsRefusalAndReport :
    refusalAndReportingAvailable .charge false = true := by decide

example : refusalAndReportingAvailable .fine false = true := by decide
example : refusalAndReportingAvailable .fine true = false := by decide
example : refusalAndReportingAvailable .other false = false := by decide

/- 原文
第十八条　私营企业在生产经营活动中应当履行下列义务：
（一）依法纳税；
（二）依法履行合同；
（三）诚实守信、守法经营，对用户和消费者负责；
（四）建立健全和执行安全生产制度；
（五）改善劳动条件，保护员工合法权益；
（六）严格遵守国家规定的工时制度，按时足额支付员工劳动报酬；
（七）接受有关行政主管部门依法实施的监督管理；
（八）法律、法规规定的其他义务。
-/

/- 私营企业遵守工时制度并按时足额支付劳动报酬。第六项要求遵守国家规定的工时制度、按时付款并足额付款。应付和实付金额按同一货币最小单位计。 -/
def hoursAndPayCompliant (workHoursCompliant paidOnTime : Bool)
    (due paid : Nat) : Bool :=
  workHoursCompliant && paidOnTime && decide (due ≤ paid)

theorem underpaymentFailsDespiteTimelyPayment (due paid : Nat)
    (shortfall : paid < due) : hoursAndPayCompliant true true due paid = false := by
  simp [hoursAndPayCompliant, Nat.not_le.mpr shortfall]

example : hoursAndPayCompliant true true 300000 300000 = true := by decide
example : hoursAndPayCompliant true true 300000 299999 = false := by decide
example : hoursAndPayCompliant true false 300000 300000 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区私营企业条例»
