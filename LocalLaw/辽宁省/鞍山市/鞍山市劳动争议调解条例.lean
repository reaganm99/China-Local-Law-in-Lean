import Std

/- 《鞍山市劳动争议调解条例》
鞍山市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fbf4b83ce8
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市劳动争议调解条例»

/- 原文
第九条　企业劳动争议调解委员会由职工代表和企业代表组成，代表人数为三人以上的单数。职工代表由工会成员担任或者由全体职工推举产生，企业代表由企业负责人指定。企业代表人数不得超过调解委员会成员总数的三分之一，女职工人数较多的单位，调解委员会成员中应当有女职工代表。企业劳动争议调解委员会主任由工会成员或者双方推举的人员担任。
企业劳动争议调解委员会接受用人单位所在市、县（市）区总工会和劳动争议仲裁机构的指导。
-/

/- 企业劳动争议调解委员会组成。人数为三人以上的单数，企业代表不超过总人数三分之一，女职工较多时须有女职工代表。 -/
def validMediationCommittee (workers enterprise : Nat)
    (manyWomen hasWomanWorkerRepresentative : Bool) : Bool :=
  let total := workers + enterprise
  (decide (3 ≤ total)) && (total % 2 == 1) &&
    (decide (3 * enterprise ≤ total)) &&
    (!manyWomen || hasWomanWorkerRepresentative)

theorem twoOfFiveExceedsEnterpriseLimit (manyWomen hasWoman : Bool) :
    validMediationCommittee 3 2 manyWomen hasWoman = false := by
  cases manyWomen <;> cases hasWoman <;> decide

example : validMediationCommittee 2 1 true true = true := by decide
example : validMediationCommittee 2 1 true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市劳动争议调解条例»
