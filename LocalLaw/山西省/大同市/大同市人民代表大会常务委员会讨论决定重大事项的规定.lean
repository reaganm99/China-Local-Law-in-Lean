import Std

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287a62003711
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第五条　本行政区域内下列重大事项须向市人大常委会报告，由市人大常委会审议：
（一）市本年度国民经济和社会发展计划内的重大建设项目实施情况；
（二）市人民政府投资的，未列入国民经济和社会发展计划的重大建设项目；
（三）本级财政预算执行情况和预算外资金收支计划执行的审计情况；
（四）基本养老保险基金、失业保险基金、住房公积金、教育基金、基本医疗保险基金等专项基金使用情况；
（五）城市总体规划、土地利用总体规划、古城保护规划的制定、变更和执行情况；
（六）本市科教兴市、计划生育、环境和资源保护的情况和重大措施；
（七）本市行政区划的调整或变更；
（八）本级行政机关的增加、合并和撤销；
（九）市人大常委会交办的公民对本级国家机关和工作人员的控告、检举、揭发和申诉的办理情况；
（十）市人民政府、市中级人民法院、市人民检察院廉政建设情况和对市人大常委会任命的工作人员严重违法、违纪的处理情况；
（十一）市人民政府、市人大专门委员会、市中级人民法院和市人民检察院提请审议的专题报告。
-/

/- 第五条第一、二项的建设项目报告。年度计划内重大建设项目报告其实施情况，市人民政府投资的计划外重大建设项目须报告项目 -/
def constructionProjectReport (major inAnnualPlan cityGovernmentInvestment : Bool) : Option String :=
  if major then
    if inAnnualPlan then some "实施情况"
    else if cityGovernmentInvestment then some "建设项目" else none
  else none

theorem unplannedProjectWithoutCityInvestment (major : Bool) :
    constructionProjectReport major false false = none := by
  cases major <;> rfl

example : constructionProjectReport true true false = some "实施情况" := by decide
example : constructionProjectReport true false true = some "建设项目" := by decide
example : constructionProjectReport false true true = none := by decide

/- 原文
第八条　提交市人大常委会讨论决定重大事项的议案按照下列程序提出：
（一）市人大常委会主任会议直接向市人大常委会提出议案，由市人大常委会会议审议；
（二）市人民政府、市人民代表大会各专门委员会、市中级人民法院、市人民检察院提出的议案，由主任会议决定提请常委会会议审议，或者先交有关的专门委员会审议并提出报告，再提请常委会会议审议；
（三）市人大常委会组成人员五人以上联名提出的议案，由主任会议决定是否提请常委会会议审议，或者先交有关的专门委员会审议并提出报告，再决定是否请常委会会议审议。
-/

/- 第八条第三项的联名议案。常委会组成人员达到五人联名时，主任会议可直接决定是否提请审议，也可先交专门委员会审议并提出报告再作决定 -/
inductive JointProposalRoute where
  | directDecision
  | committeeReviewAndReport
  deriving DecidableEq

def jointProposalRoutes (jointMembers : Nat) : List JointProposalRoute :=
  if 5 ≤ jointMembers then [.directDecision, .committeeReviewAndReport] else []

theorem fewerThanFiveCannotUseCommitteeReviewRoute (members : Nat) (h : members < 5) :
    JointProposalRoute.committeeReviewAndReport ∉ jointProposalRoutes members := by
  simp [jointProposalRoutes, Nat.not_le.mpr h]

example : JointProposalRoute.directDecision ∈ jointProposalRoutes 5 := by decide
example : JointProposalRoute.committeeReviewAndReport ∉ jointProposalRoutes 4 := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会讨论决定重大事项的规定»
