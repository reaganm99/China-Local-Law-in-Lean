import Std

/- 《宁夏回族自治区进出口商品检验监督管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1997-06-12，施行日 1997-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区进出口商品检验监督管理条例»

/- 原文
第三十一条　从事进出口商品贸易的企业，应当及时向宁夏商检机构提供进出口商品的计划、合同、协议及进口到货和商品流向情况。
-/

/- 第三十一条的企业信息提供义务。进出口商品贸易企业应及时向宁夏商检机构提供计划、合同、协议、进口到货和商品流向情况。 -/
def reportingComplete (timely plans contracts agreements arrivals flows : Bool) : Bool :=
  timely && plans && contracts && agreements && arrivals && flows

theorem commodityFlowRequired (flows : Bool) :
    reportingComplete true true true true true flows = flows := by
  cases flows <;> decide

example : reportingComplete true true true true true true = true := by decide
example : reportingComplete true true true true false true = false := by decide

/- 原文
第四十三条　当事人对商检机构的处罚决定不服的，可以自收到处罚通知之日起30日内，向作出处罚决定的商检机构或者其上级商检机构申请复议。当事人对复议决定不服的，可以自收到复议决定书之日起30日内，向人民法院提起诉讼。
当事人逾期不申请复议，也不提起诉讼，又不履行处罚决定的，由作出处罚决定的商检机构申请人民法院强制执行。
-/

/- 第四十三条首款的复议和诉讼期限。自收到处罚通知之日起三十日内可以向原机关或者其上级机关申请复议。自收到复议决定书之日起三十日内可以向人民法院起诉。 -/
def timelyReconsideration (daysSinceNotice : Nat) (originalAgency superiorAgency : Bool) : Bool :=
  decide (daysSinceNotice ≤ 30) && (originalAgency || superiorAgency)

def timelyCourtAction (daysSinceReconsiderationDecision : Nat) (filedInCourt : Bool) : Bool :=
  decide (daysSinceReconsiderationDecision ≤ 30) && filedInCourt

theorem reconsiderationDeadlineBoundary (original superior : Bool) :
    timelyReconsideration 30 original superior = (original || superior) ∧
      timelyReconsideration 31 original superior = false := by
  cases original <;> cases superior <;> decide

example : timelyReconsideration 30 false true = true := by decide
example : timelyReconsideration 10 false false = false := by decide
example : timelyCourtAction 30 true = true := by decide
example : timelyCourtAction 31 true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区进出口商品检验监督管理条例»
