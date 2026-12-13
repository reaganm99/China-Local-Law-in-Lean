import Std

/- 《临汾市晋西太德塬生态保护条例》
临汾市人民代表大会常务委员会 · 索引公布日 2024-01-27，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市晋西太德塬生态保护条例»

/- 原文
第二十四条　区域内河道新设、改设或者扩大排污口，应当按照国家、省有关规定报经批准。区域内水环境质量不达标的水功能区，除污水集中处理设施等重要民生工程的排污口外，应当严格控制新设、改设或者扩大排污口。
-/

/- 区域内河道排污口。新设、改设或扩大须报经批准，水质不达标水功能区的严格控制规则设重要民生工程例外。 -/
inductive OutletChange where
  | establish | alter | enlarge | none

def outletApprovalRequired (inRegionalRiver : Bool) (change : OutletChange) : Bool :=
  inRegionalRiver && (match change with
    | .establish | .alter | .enlarge => true
    | .none => false)

def outletStrictControl (inRegionalRiver : Bool) (change : OutletChange)
    (waterFunctionZoneBelowStandard importantPublicWelfare : Bool) : Bool :=
  outletApprovalRequired inRegionalRiver change &&
    waterFunctionZoneBelowStandard && !importantPublicWelfare

theorem publicWelfareOutletStillRequiresApproval (change : OutletChange)
    (activeChange : change ≠ .none) :
    outletApprovalRequired true change = true ∧
      outletStrictControl true change true true = false := by
  cases change <;> simp_all [outletApprovalRequired, outletStrictControl]

example : outletStrictControl true .enlarge true false = true := by decide
example : outletStrictControl true .alter true true = false := by decide
example : outletApprovalRequired true .establish = true := by decide

/- 原文
第四十条　市人民政府对治理保护不力、问题突出、群众反映集中的地区，可以约谈所在地县级人民政府及其有关部门主要负责人，并要求其采取措施限期整改。
-/

/- 市人民政府约谈及限期整改。治理保护不力、问题突出、群众反映集中时，市政府可以约谈有关主要负责人并要求限期整改。 -/
def mayInterviewAndRequireCorrection
    (weakProtection prominentProblems concentratedReports : Bool) : Bool :=
  weakProtection && prominentProblems && concentratedReports

theorem concentratedReportsNeededForArticle40 (weakProtection prominentProblems : Bool) :
    mayInterviewAndRequireCorrection weakProtection prominentProblems false = false := by
  simp [mayInterviewAndRequireCorrection]

example : mayInterviewAndRequireCorrection true true true = true := by decide
example : mayInterviewAndRequireCorrection true false true = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市晋西太德塬生态保护条例»
