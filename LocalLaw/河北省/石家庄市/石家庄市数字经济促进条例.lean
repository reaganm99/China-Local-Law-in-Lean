import Std

/- 《石家庄市数字经济促进条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2023-12-31
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市数字经济促进条例»

/- 原文
第十二条　除法律、法规另有规定外，数字基础设施建设可以采取政府投资、政企合作、特许经营等多种方式；符合条件的各类市场主体和社会资本，有权平等参与数字基础设施投资、建设和运营。
-/

/- 数字基础设施平等参与。法律、法规无特别规定且主体符合条件时，适用本条的平等参与保障 -/
def generalEqualParticipationApplies (qualified specialRule : Bool) : Bool :=
  qualified && !specialRule

theorem specialRuleLimitsEqualParticipation (qualified : Bool) :
    generalEqualParticipationApplies qualified true = false := by
  cases qualified <;> decide

example : generalEqualParticipationApplies true false = true := by decide
example : generalEqualParticipationApplies false false = false := by decide

/- 原文
第五十九条　市、县（市、区）人民政府及其有关部门应当对数字经济领域的新技术、新产业、新业态、新模式在法律法规允许的范围内实行包容审慎监管。
促进数字经济发展工作中出现失误或者偏差，但同时符合下列条件的，对有关单位和个人不作负面评价：
（一）符合国家、省、市确定的改革方向；
（二）未违反法律、法规禁止性、义务性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未牟取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 失误或偏差的评价保护。五项条件须同时符合，第五项可通过主动挽回损失、消除不良影响或者有效阻止危害结果发生满足 -/
def negativeEvaluationProtection
    (mistakeOrDeviation reformAligned obeysProhibitionsAndDuties lawfulDecision
      diligent privateGain lossRecovered adverseEffectsRemoved harmPrevented : Bool) : Bool :=
  mistakeOrDeviation && reformAligned && obeysProhibitionsAndDuties && lawfulDecision &&
    diligent && !privateGain && (lossRecovered || adverseEffectsRemoved || harmPrevented)

theorem privateGainBlocksEvaluationProtection (recovered removed prevented : Bool) :
    negativeEvaluationProtection true true true true true true recovered removed prevented =
      false := by
  simp [negativeEvaluationProtection]

example : negativeEvaluationProtection true true true true true false false true false =
    true := by decide
example : negativeEvaluationProtection true true true true true false false false false =
    false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市数字经济促进条例»
