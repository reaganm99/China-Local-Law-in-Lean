import Std

/- 《宁夏回族自治区优化营商环境条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-04-18，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区优化营商环境条例»

/- 原文
第三十七条　县级以上人民政府和有关部门应当推行工程建设项目联合测绘、联合审图、联合验收等制度，提高审批时效。经联合审查后，除法律、法规规定外，其他部门不得再进行单项技术审查。
-/

/- 联合审查后的单项技术审查。已经联合审查且无法律、法规另行规定时，其他部门不得再进行单项技术审查。 -/
def repeatTechnicalReviewBar (jointReviewDone statutoryException : Bool) : Bool :=
  jointReviewDone && !statutoryException

theorem repeatTechnicalReviewBarConditions (jointReviewDone statutoryException : Bool) :
    repeatTechnicalReviewBar jointReviewDone statutoryException = true ↔
      jointReviewDone = true ∧ statutoryException = false := by
  cases jointReviewDone <;> cases statutoryException <;> decide

example : repeatTechnicalReviewBar true false = true := by decide
example : repeatTechnicalReviewBar true true = false := by decide
example : repeatTechnicalReviewBar false false = false := by decide

/- 原文
第六十一条　对市场主体违法行为轻微并及时改正，没有造成社会危害后果的，依法不予行政处罚。初次违法且危害后果轻微并及时改正的，依法可以不予行政处罚。
-/

/- 市场主体轻微违法的两类不予行政处罚情形。轻微违法、及时改正且无社会危害后果的依法不罚；初次违法、危害后果轻微且及时改正的依法可以不罚。 -/
def mandatoryNoPenalty (minorViolation timelyCorrection noSocialHarm : Bool) : Bool :=
  minorViolation && timelyCorrection && noSocialHarm

def discretionaryNoPenalty (firstViolation minorHarm timelyCorrection : Bool) : Bool :=
  firstViolation && minorHarm && timelyCorrection

theorem noPenaltyRequiresPromptCorrection
    (minorViolation noSocialHarm firstViolation minorHarm timelyCorrection : Bool)
    (eligible : mandatoryNoPenalty minorViolation timelyCorrection noSocialHarm = true ∨
      discretionaryNoPenalty firstViolation minorHarm timelyCorrection = true) :
    timelyCorrection = true := by
  cases timelyCorrection with
  | false => simp [mandatoryNoPenalty, discretionaryNoPenalty] at eligible
  | true => rfl

example : mandatoryNoPenalty true true true = true := by decide
example : mandatoryNoPenalty true false true = false := by decide
example : discretionaryNoPenalty true true true = true := by decide
example : discretionaryNoPenalty false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区优化营商环境条例»
