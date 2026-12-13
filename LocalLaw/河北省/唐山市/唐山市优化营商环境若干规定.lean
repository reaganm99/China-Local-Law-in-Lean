import Std

/- 《唐山市优化营商环境若干规定》
唐山市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市优化营商环境若干规定»

/- 原文
第十一条　市、县级人民政府及其有关部门应当公布惠企政策目录清单，建立完善优惠政策免予申报的工作机制，通过政府部门信息共享等方式，对符合条件的经营主体实行优惠政策免予申报、直接享受；确需经营主体提出申请的优惠政策，应当合理设置并公开申请条件，简化申报手续，推行全程网上办理，实现一次申报、快速兑现。
市、县级人民政府及其有关部门应当通过河北惠企利民政策通平台，为符合条件的经营主体主动精准推送惠企政策，并给予指导帮助。
-/

/- 符合条件的经营主体享受惠企政策。符合条件时须精准推送政策并给予指导帮助，按是否确需申请区分直接享受与简化申请两种办理要求。 -/
def enterprisePolicyMet
    (eligible applicationNecessary directAccess streamlinedApplication platformPushAndGuidance : Bool) : Bool :=
  !eligible || ((if applicationNecessary then streamlinedApplication else directAccess) &&
    platformPushAndGuidance)

theorem eligibleWithoutApplicationGetsBoth
    (directAccess streamlinedApplication platformPushAndGuidance : Bool) :
    enterprisePolicyMet true false directAccess streamlinedApplication platformPushAndGuidance =
      (directAccess && platformPushAndGuidance) := rfl

example : enterprisePolicyMet true false true false true = true := by decide
example : enterprisePolicyMet true false false true true = false := by decide
example : enterprisePolicyMet true true false true true = true := by decide

/- 原文
第二十八条　国家机关及其工作人员在优化营商环境改革创新工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责：
（一）符合国家和省确定的改革方向；
（二）未违反法律、法规禁止性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未谋取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 营商环境改革创新容错条件。将先行先试中因缺乏经验出现失误和列举的五项条件合取，其中补救条件可由三类行为之一满足。 -/
def reformLeniencyEligible
    (coveredMistake aligned consistentlyLawful lawfulProcedure diligent noPrivateGain
      recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  coveredMistake && aligned && consistentlyLawful && lawfulProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedImpact || preventedHarm)

theorem preventingHarmSatisfiesRemedialCondition (recoveredLoss removedImpact : Bool) :
    reformLeniencyEligible true true true true true true recoveredLoss removedImpact true = true := by
  cases recoveredLoss <;> cases removedImpact <;> decide

example : reformLeniencyEligible true true true true true true false false true = true := by decide
example : reformLeniencyEligible true true true true true true false false false = false := by decide
example : reformLeniencyEligible true true true true true false true true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市优化营商环境若干规定»
