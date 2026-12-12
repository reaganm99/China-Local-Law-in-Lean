import Std

/-
《北京市数字经济促进条例》 · 2022年11月25日通过，2023年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
-/

namespace LocalLaw.«北京市».«数字经济促进»

/- 原文
第七条　市统计部门会同经济和信息化部门完善数字经济统计测度和评价体系，开展数字经济评价，定期向社会公布主要统计结果、监测结果和综合评价指数。
-/

-- 限于两部门向社会定期公布的义务，各参数表示对应内容已定期公开。
@[reducible]
def periodicRelease (mainStatistics monitoringResults evaluationIndex : Bool) : Prop :=
  mainStatistics = true ∧ monitoringResults = true ∧ evaluationIndex = true

theorem periodicReleaseNeedsEvaluationIndex (evaluationIndex : Bool) :
    periodicRelease true true evaluationIndex ↔ evaluationIndex = true := by
  simp [periodicRelease]

example : periodicRelease true true true := by decide
example : ¬ periodicRelease true true false := by decide
example : ¬ periodicRelease false true true := by decide

/- 原文
第十四条　除法律、行政法规另有规定外，数字基础设施建设可以采取政府投资、政企合作、特许经营等多种方式；符合条件的各类市场主体和社会资本，有权平等参与投资、建设和运营。

第三章　数据资源
-/

-- 限于投资、建设和运营的平等参与权，输入主体为市场主体或社会资本。
@[reducible]
def participationRightUnderArticle (qualified overridingProvision : Bool) : Prop :=
  qualified = true ∧ overridingProvision = false

theorem qualificationRequiredUnderGeneralRule (qualified : Bool) :
    participationRightUnderArticle qualified false ↔ qualified = true := by
  simp [participationRightUnderArticle]

example : participationRightUnderArticle true false := by decide
example : ¬ participationRightUnderArticle false false := by decide
example : ¬ participationRightUnderArticle true true := by decide

/- 原文
第五十四条　政务服务、卫生健康、民政、经济和信息化等部门应当采取措施，鼓励为老年人、残疾人等提供便利适用的智能化产品和服务，推进数字无障碍建设。对使用数字公共服务确有困难的人群，应当提供可替代的服务和产品。
-/

-- 限于第二句的替代义务，困难事实由调用方核实。
@[reducible]
def alternativesProvidedWhenRequired
    (hasActualDifficulty alternateService alternateProduct : Bool) : Prop :=
  hasActualDifficulty = true → alternateService = true ∧ alternateProduct = true

theorem difficultyRequiresBothAlternatives (alternateService alternateProduct : Bool) :
    alternativesProvidedWhenRequired true alternateService alternateProduct ↔
      alternateService = true ∧ alternateProduct = true := by
  simp [alternativesProvidedWhenRequired]

example : alternativesProvidedWhenRequired true true true := by decide
example : alternativesProvidedWhenRequired false false false := by decide
example : ¬ alternativesProvidedWhenRequired true true false := by decide

end LocalLaw.«北京市».«数字经济促进»
