import Std

/- 《杭州高新技术产业开发区条例》
杭州市人民代表大会 · 索引公布日 2026-06-02，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州高新技术产业开发区条例»

/- 原文
第十二条　支持高新区按照包容审慎原则推动新技术、新产业、新业态发展，允许相关市场主体就法律、法规未禁止事项先行先试，开展产品、服务和商业模式创新。支持高新区按照风险可控等原则探索沙盒监管机制。
在高新区范围内改革创新出现失误，但是符合国家和省、市确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除相关责任。
-/

/- 区内改革创新失误的免责条件。将改革方向、法定程序、勤勉、无私利列为共同条件，补救措施满足法条三种情形之一即可 -/
def qualifiesForRelief (withinZone mistake direction procedure diligent noPrivateGain
    recovered removedImpact preventedHarm : Bool) : Bool :=
  withinZone && mistake && direction && procedure && diligent && noPrivateGain &&
    (recovered || removedImpact || preventedHarm)

theorem effectivePreventionSuffices :
    qualifiesForRelief true true true true true true false false true = true := by decide

example : qualifiesForRelief true true true true true true false true false = true := by decide
example : qualifiesForRelief true true true true true false true true true = false := by decide

/- 原文
第二十六条　市人民政府对高新区内列入省、市年度重点建设项目计划的项目，应当在市土地利用年度计划中保障建设用地指标。
市人民政府支持新增建设用地指标在高新区及市人民政府根据高新技术产业发展需要划定的特定区域范围内统筹调配，市有关部门应当与高新区管委会、高新区及特定区域所在地的区、县（市）人民政府建立土地统筹使用的协调机制。
-/

/- 年度计划中的建设用地指标保障。在高新区内且列入省或市年度重点建设项目计划的项目触发市级计划中的用地指标保障义务 -/
def requiresLandQuota (withinZone provincialPlan municipalPlan : Bool) : Bool :=
  withinZone && (provincialPlan || municipalPlan)

theorem provincialListingSufficesWithinZone (municipalPlan : Bool) :
    requiresLandQuota true true municipalPlan = true := by
  simp [requiresLandQuota]

example : requiresLandQuota true false true = true := by decide
example : requiresLandQuota false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州高新技术产业开发区条例»
