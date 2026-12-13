import Std

/- 《山西省传统村落保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
-/

namespace LocalLaw.«山西省».«本级».«山西省传统村落保护条例»

/- 原文
第二十条　传统村落保护范围内新建、扩建、改建和修缮等建设活动，应当经乡（镇）人民政府、街道办事处初审后，按照有关规定报县（市、区）人民政府住房和城乡建设、规划主管部门同意。
-/

/- 保护范围内建设活动的审批程序。建设活动应当先经乡镇人民政府或街道办事处初审，再按规定报县级住房和城乡建设、规划主管部门同意。 -/
def satisfiesConstructionProcedure
    (inProtectedArea reviewBeforeSubmission competentApproval : Bool) : Bool :=
  !inProtectedArea || (reviewBeforeSubmission && competentApproval)

theorem approval_without_preliminary_review_insufficient :
    satisfiesConstructionProcedure true false true = false := by
  decide

example : satisfiesConstructionProcedure true true true = true := by decide
example : satisfiesConstructionProcedure true true false = false := by decide

/- 原文
第三十四条　村（居）民委员会可以在所有权人自愿的前提下，通过以旧换新或者产权置换等方式，保护利用闲置传统建筑。
-/

/- 村（居）民委员会对闲置传统建筑的保护利用。以旧换新或产权置换属于列举方式，适用对象为闲置传统建筑，并以所有权人自愿为前提。 -/
inductive ListedReuseMethod where
  | replaceOld
  | exchangeTitle

def mayReuseTraditionalBuilding
    (idleTraditionalBuilding ownerVoluntary : Bool)
    (_method : ListedReuseMethod) : Bool :=
  idleTraditionalBuilding && ownerVoluntary

theorem exchange_requires_owner_consent (idle : Bool) :
    mayReuseTraditionalBuilding idle false .exchangeTitle = false := by
  cases idle <;> decide

example : mayReuseTraditionalBuilding true true .replaceOld = true := by decide
example : mayReuseTraditionalBuilding false true .exchangeTitle = false := by decide

end LocalLaw.«山西省».«本级».«山西省传统村落保护条例»
