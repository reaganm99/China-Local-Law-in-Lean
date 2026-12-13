import Std

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
大连市人民代表大会常务委员会 · 索引公布日 2019-10-22，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市人民代表大会常务委员会讨论、决定重大事项的规定»

/- 原文
第十八条　市人大常委会主任会议提出重大事项议案或者报告的，由主任会议委托有关人员在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提出重大事项议案或者报告的，由其负责人在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
市人大常委会组成人员联名提出重大事项议案的，由议案联名人推举其中一人在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
-/

/- 三类提案主体的说明程序。主任会议委托有关人员，机构由负责人说明，联名人推举其中一人 -/
inductive ProposalOrigin where
  | chairMeeting | listedInstitution | jointSponsors

inductive Presenter where
  | commissioned | institutionalHead | electedCoSponsor
  deriving DecidableEq

def presenterFor : ProposalOrigin → Presenter
  | .chairMeeting => .commissioned
  | .listedInstitution => .institutionalHead
  | .jointSponsors => .electedCoSponsor

theorem jointSponsorsSelectPresenter :
    presenterFor .jointSponsors = .electedCoSponsor := rfl

example : presenterFor .chairMeeting = .commissioned := by decide
example : presenterFor .jointSponsors ≠ .institutionalHead := by decide

/- 原文
第二十一条　违反本规定，有下列情形之一的，市人大常委会组成人员可以依法提出询问、质询；必要时，市人大常委会可以依法组织关于特定问题的调查委员会进行调查。
（一）有本规定第二十条第一项规定的情形，且未在市人大常委会责成改正的期限内予以改正的；
（二）对市人大常委会提出的重大事项的审议意见未予研究处理的；
（三）对市人大常委会作出的有关重大事项的决定、决议未予执行的；
（四）对市人大常委会作出的有关重大事项的决定、决议执行不力造成严重后果的。
对违反本规定的相关责任人员，由有关机关依法追究责任。
-/

/- 第一至四项询问质询触发条件。第一项须逾责令改正期限仍未改正，第四项须有严重后果 -/
def inquiryGround (article20First overdueUncorrected opinionUnaddressed
    decisionUnexecuted poorExecution seriousConsequence : Bool) : Bool :=
  (article20First && overdueUncorrected) || opinionUnaddressed ||
    decisionUnexecuted || (poorExecution && seriousConsequence)

theorem firstGroundNeedsMissedDeadline (overdueUncorrected : Bool) :
    inquiryGround true overdueUncorrected false false false false = overdueUncorrected := by
  cases overdueUncorrected <;> rfl

example : inquiryGround true true false false false false = true := by decide
example : inquiryGround false false false false true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市人民代表大会常务委员会讨论、决定重大事项的规定»
