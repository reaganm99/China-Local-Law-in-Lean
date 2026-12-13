import Std

/- 《鞍山市优化营商环境条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2021-10-25，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市优化营商环境条例»

/- 原文
第六十五条　各级机关和有关部门、单位违反本条例规定，有损害营商环境行为的，由有关机关根据有关规定给予相应处理；受到责任追究的，取消当年评先评优资格。
各级机关和有关部门、单位工作人员违反本条例规定，受到责令限期整改、责令书面检查、公开道歉、通报批评、诫勉谈话、停职检查、调离工作岗位责任追究的，取消当年评先评优资格；受到引咎辞职、责令辞职、免职责任追究的，年度考核评为不称职，一年内不得重新担任与其原任职务相当的领导职务。
-/

/- 工作人员受到责任追究后的年度考核和任职限制。引咎辞职、责令辞职或者免职触发年度考核不称职，并在一年内限制担任相当领导职务。 -/
def resignationOrRemoval (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

-- 三种措施均限于本条规定的工作人员责任追究。
def unsatisfactoryAssessment (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

def equivalentOfficeBar (qualifyingMeasure withinOneYear equivalentOffice : Bool) : Bool :=
  qualifyingMeasure && withinOneYear && equivalentOffice

theorem assessment_and_reappointment_restriction
    (voluntaryResignation orderedResignation removal : Bool)
    (h : resignationOrRemoval voluntaryResignation orderedResignation removal = true) :
    unsatisfactoryAssessment voluntaryResignation orderedResignation removal = true ∧
    equivalentOfficeBar (resignationOrRemoval voluntaryResignation orderedResignation removal)
      true true = true := by
  exact ⟨h, by simp [equivalentOfficeBar, h]⟩

example : unsatisfactoryAssessment false false false = false := rfl

example : equivalentOfficeBar (resignationOrRemoval false true false) true true = true := by decide
example : equivalentOfficeBar (resignationOrRemoval false true false) false true = false := by decide
example : equivalentOfficeBar (resignationOrRemoval false false true) true false = false := by decide

/- 原文
第六十六条　各级机关和有关部门、单位及其工作人员在优化营商环境、推进深化改革中探索试验、敢于担当，工作中出现失误错误，但符合下列条件之一的，对有关单位和个人不作负面评价，免予追究责任：
（一）符合国家和省确定的改革方向；
（二）未违反法律、法规禁止性、义务性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未牟取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 改革探索失误的免责。优化营商环境和深化改革中的担当探索发生失误，符合五项情形之一即不作负面评价、免予追责。 -/
def reformTrialExemption (trialError reformDirection noBreachOfBanOrDuty lawfulProcedure
    diligent noPrivateGain recoveredLoss removedIllEffect preventedHarm : Bool) : Bool :=
  trialError && (reformDirection || noBreachOfBanOrDuty || lawfulProcedure ||
    (diligent && noPrivateGain) || recoveredLoss || removedIllEffect || preventedHarm)

theorem diligent_and_disinterested_trial_qualifies
    (direction lawfulAct procedure recovered removed prevented : Bool) :
    reformTrialExemption true direction lawfulAct procedure true true
      recovered removed prevented = true := by
  simp [reformTrialExemption]

example : reformTrialExemption true false false false false false false false true = true := by decide
example : reformTrialExemption true false false false true false false false false = false := by decide
example : reformTrialExemption false true true true true true true true true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市优化营商环境条例»
