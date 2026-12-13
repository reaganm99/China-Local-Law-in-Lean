import Std

/- 《河北省重点建设项目稽察条例》
河北省人民代表大会常务委员会 · 索引公布日 2002-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
-/

namespace LocalLaw.«河北省».«本级».«河北省重点建设项目稽察条例»

/- 原文
第九条　重点建设项目稽察可以采取经常性稽察和专项性稽察的形式。经常性稽察是指对项目建设活动进行全过程的监督检查；专项性稽察是指对项目建设某个环节或者某类建设项目进行监督检查。
-/

/- 稽察形式。经常性稽察覆盖项目建设全过程，专项性稽察可以针对建设环节或某类项目 -/
inductive InspectionScope where
  | fullProcess | constructionPhase | projectCategory

def regularInspection : InspectionScope → Bool
  | .fullProcess => true
  | _ => false

def specialInspection : InspectionScope → Bool
  | .constructionPhase | .projectCategory => true
  | .fullProcess => false

theorem constructionPhaseIsSpecialInspection :
    specialInspection .constructionPhase = true ∧
    regularInspection .constructionPhase = false := by decide

example : regularInspection .fullProcess = true := by decide
example : specialInspection .fullProcess = false := by decide

/- 原文
第二十四条　重点建设项目稽察工作专项经费应列入省本级财政预算，不得由被稽察单位开支。
-/

/- 专项经费。专项经费应列入省本级财政预算，禁止由被稽察单位开支 -/
def inspectionFundingComplies (inProvincialBudget paidByInspectedUnit : Bool) : Bool :=
  inProvincialBudget && !paidByInspectedUnit

theorem inspectedUnitPaymentViolatesFundingRule (inProvincialBudget : Bool) :
    inspectionFundingComplies inProvincialBudget true = false := by
  cases inProvincialBudget <;> decide

example : inspectionFundingComplies true false = true := by decide
example : inspectionFundingComplies false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省重点建设项目稽察条例»
