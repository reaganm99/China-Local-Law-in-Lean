import Std

/- 《辽宁省企业权益保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-11-28，施行日 2020-02-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省企业权益保护条例»

/- 原文
第三十二条　行政、司法机关办理涉及企业的各类案件，应当充分调查，依法、依规、审慎立案；规范使用调查性侦查措施；依法慎用羁押性强制措施。严格区分经济纠纷与经济犯罪的界限，防止采用刑事手段不当干预经济纠纷，防止将民事责任变为刑事责任。严格区分企业财产与个人财产、涉案人员个人财产与家庭成员财产，保护企业、企业经营者及利益关系人的合法权益。
完善办理涉企案件的监督制约机制，防止和纠正对企业违法立案、越权办案、违反程序、滥用刑事追诉权插手经济纠纷等行为。加强对企业债务纠纷、股权纠纷、劳动争议、工伤赔偿等案件的监督。
-/

/- 第一款首句，行政机关办理涉企案件的调查与立案。行政机关办理涉企案件，应当充分调查，并依法、依规、审慎立案 -/
def administrativeCaseReview (administrativeEnterpriseCase investigated
    lawfulFiling compliantFiling prudentFiling : Bool) : Bool :=
  !administrativeEnterpriseCase ||
    (investigated && lawfulFiling && compliantFiling && prudentFiling)

theorem administrativeCaseReviewRejectsMissingRequirement
    (investigated lawfulFiling compliantFiling prudentFiling : Bool)
    (missing : investigated = false ∨ lawfulFiling = false ∨
      compliantFiling = false ∨ prudentFiling = false) :
    administrativeCaseReview true investigated lawfulFiling compliantFiling prudentFiling =
      false := by
  rcases missing with h | h | h | h <;>
    simp [administrativeCaseReview, h]

example : administrativeCaseReview true true true true true = true := by decide
example : administrativeCaseReview true true true false true = false := by decide

/- 原文
第三十三条　行政、司法机关查封、扣押、冻结以及处置涉案财物，应当依照法定条件和程序进行，不得超权限、超范围、超数额、超时限查封、扣押、冻结。确需对企业采取查封、扣押、冻结等强制措施的，除依法需责令关闭企业的情形外，在条件允许的情况下，应当为企业预留必要的流动资金和往来账户；对企业正在投入生产经营和正在用于科技创新、产品研发的设备、技术资料和资金等，一般不予查封、扣押、冻结；确需提取违法证据的，可以采取拍照、复制等方式提取。
-/

/- 行政机关对企业采取查封、扣押、冻结时的资金与账户预留。确需采取所列措施且条件允许时，除依法需责令关闭企业的情形，应当预留必要流动资金和往来账户 -/
def enterpriseReserveReview (necessaryAdministrativeMeasure conditionsPermit
    closureRequiredByLaw fundsReserved accountsReserved : Bool) : Bool :=
  !(necessaryAdministrativeMeasure && conditionsPermit && !closureRequiredByLaw) ||
    (fundsReserved && accountsReserved)

theorem requiredEnterpriseReservesNeedFundsAndAccounts
    (fundsReserved accountsReserved : Bool)
    (complies : enterpriseReserveReview true true false fundsReserved accountsReserved = true) :
    fundsReserved = true ∧ accountsReserved = true := by
  simpa [enterpriseReserveReview] using complies

example : enterpriseReserveReview true true false true true = true := by decide
example : enterpriseReserveReview true true false true false = false := by decide
example : enterpriseReserveReview true true false false true = false := by decide
example : enterpriseReserveReview true true true false false = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省企业权益保护条例»
