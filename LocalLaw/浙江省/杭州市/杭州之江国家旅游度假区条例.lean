import Std

/- 《杭州之江国家旅游度假区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-12-03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州之江国家旅游度假区条例»

/- 原文
第十四条　度假区鼓励开发建设和经营下列项目：
（一）度假村、宾馆、餐饮、购物设施；
（二）休闲、娱乐、游乐和文化、体育、健身设施；
（三）旅游、现代会展、商务办公、观光农业及其他第三产业项目；
（四）与旅游业直接有关的无污染的生产性项目；
（五）与度假区相配套的公用基础设施。
-/

/- 第十四条第四项。生产性项目须同时与旅游业直接有关且无污染，方符合第四项鼓励范围 -/
def encouragedProduction (directlyTourismRelated pollutionFree : Bool) : Bool :=
  directlyTourismRelated && pollutionFree

theorem qualifyingProductionHasBothConditions (related clean : Bool)
    (h : encouragedProduction related clean = true) : related = true ∧ clean = true := by
  simpa [encouragedProduction] using h

example : encouragedProduction true true = true := by decide
example : encouragedProduction true false = false := by decide

/- 原文
第十五条　在度假区内兴办企业，由投资者向度假区管委会提出申请，按规定权限和程序批准（旅游项目按生产性项目限额审批）后，依法办理工商登记和税务登记等有关手续。
-/

/- 第十五条旅游项目审批及登记前置条件。度假区内兴办旅游企业须向管委会申请，并按规定权限和程序及生产性项目限额获批，再办理登记 -/
def registrationPrerequisites
    (appliedToCommittee approvedByAuthorityAndProcedure tourism productionLimitApproval : Bool) :
    Bool :=
  appliedToCommittee && approvedByAuthorityAndProcedure && (!tourism || productionLimitApproval)

theorem missingTourismApprovalBlocksRegistration (applied approved : Bool) :
    registrationPrerequisites applied approved true false = false := by
  simp [registrationPrerequisites]

example : registrationPrerequisites true true true true = true := by decide
example : registrationPrerequisites false true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州之江国家旅游度假区条例»
