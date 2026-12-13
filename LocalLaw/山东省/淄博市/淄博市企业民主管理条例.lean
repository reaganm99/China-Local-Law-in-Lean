import Std

/- 《淄博市企业民主管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2015-09-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市企业民主管理条例»

/- 原文
第三十条　厂务公开的基本形式和主要载体是职工代表大会。
厂务公开的形式还包括厂务公开栏、厂情发布会、厂务联席会、向职工董事和职工监事通报、企业内部信息网络、广播、电视、厂报等。
-/

/- 厂务公开途径。职工代表大会是基本形式和主要载体，其余公开形式包括所列公告、通报和媒介。 -/
inductive DisclosureChannel where
  | workersCongress | noticeBoard | briefing | jointMeeting | notifyEmployeeDirectorsAndSupervisors
  | internalNetwork | radio | television | factoryNewspaper | other
  deriving DecidableEq
inductive DisclosureRole where
  | primary | supplemental | unclassified
  deriving DecidableEq
def factoryDisclosureRole : DisclosureChannel → DisclosureRole
  | .workersCongress => .primary
  | .other => .unclassified
  | _ => .supplemental
theorem workersCongressIsPrimaryIff (channel : DisclosureChannel) :
    factoryDisclosureRole channel = .primary ↔ channel = .workersCongress := by
  cases channel <;> decide
example : factoryDisclosureRole .noticeBoard = .supplemental := by decide
example : factoryDisclosureRole .noticeBoard ≠ .primary := by decide

/- 原文
第三十七条　工资集体协商一般每年进行一次，协商双方可以就下列内容开展协商:
（一）工资分配制度、工资标准和工资分配形式；
（二）职工年度平均工资水平及其调整幅度；
（三）奖金、津贴、补贴等分配办法；
（四）工资支付办法；
（五）计时工资、计件单价、劳动定额标准；
（六）加班加点工资待遇；
（七）试用期以及病、事假等期间的工资待遇；
（八）其他福利待遇；
（九）工资协议的起止时间；
（十）变更、解除工资协议的程序；
（十一）工资协议的终止条件；
（十二）工资协议的违约责任；
（十三）双方认为应当协商约定的其他事项。
-/

/- 年度协商与议题。工资集体协商原则上每年一次，可协商所列十二类议题及双方认为应当约定的其他议题。 -/
inductive WageTopic where
  | distributionSystemsStandardsForm | averageWageAndAdjustment | bonusesAllowancesSubsidies
  | payment | timePieceAndQuotas | overtime | probationAndLeave | otherBenefits | dates
  | amendmentAndRescission | termination | breachLiability | other
def isOrdinaryAnnualBargainingSchedule (sessionsPerYear : Nat) : Bool := sessionsPerYear == 1
def wageBargainingTopicAllowed (topic : WageTopic) (agreedByBothParties : Bool) : Bool :=
  match topic with
  | .other => agreedByBothParties
  | _ => true
theorem additionalWageTopicIff (agreedByBothParties : Bool) :
    wageBargainingTopicAllowed .other agreedByBothParties = true ↔ agreedByBothParties = true := by rfl
example : wageBargainingTopicAllowed .breachLiability false = true := by decide
example : wageBargainingTopicAllowed .other false = false := by decide
example : isOrdinaryAnnualBargainingSchedule 1 = true := by decide
example : isOrdinaryAnnualBargainingSchedule 2 = false := by decide

/- 原文
第五十一条　工资协议期满前三个月内，职工和企业双方均可向对方书面提出协商要约，进行下一轮的工资集体协商。
-/

/- 下一轮协商要约期限。员工方和企业方可在期满前三个月内书面向对方要约。模型传入已按历法计算的窗口起点。 -/
def wageOfferAllowed (authorizedParty written deliveredToOtherParty : Bool) (windowStart expiry day : Nat) : Bool :=
  authorizedParty && written && deliveredToOtherParty && decide (windowStart ≤ day ∧ day < expiry)
theorem wageOfferWindowIff (windowStart expiry day : Nat) :
    wageOfferAllowed true true true windowStart expiry day = true ↔ windowStart ≤ day ∧ day < expiry := by
  simp [wageOfferAllowed]
example : wageOfferAllowed true true true 100 192 100 = true := by decide
example : wageOfferAllowed true true true 100 192 99 = false := by decide
example : wageOfferAllowed true true true 100 192 192 = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市企业民主管理条例»
