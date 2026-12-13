import Std

/- 《上海市公路管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
-/

namespace LocalLaw.«上海市».«本级».«上海市公路管理条例»

/- 原文
第三十九条　新建、扩建、改建的公路竣工后五年内或者大修的公路竣工后三年内，不得挖掘。因特殊情况需要挖掘的，应当按照规定向市交通行政管理部门或者区交通行政管理部门交纳掘路修复费一至五倍的费用；影响交通安全的，还应当经公安交通管理部门批准。
因地下管线设施发生故障需要挖掘公路及公路用地进行紧急抢修的，抢修单位可以先行掘路，但应当立即通知市交通行政管理部门或者区交通行政管理部门和公安交通管理部门，并且在二十四小时内补办紧急掘路手续。
-/

/- 第一款。以是否仍在法定保护期作为输入，仅建模非紧急挖掘及特殊情形的费用和同意条件。 -/
def nonEmergencyDigComplies (inProtectedPeriod specialNeed affectsTraffic approved : Bool)
    (repairFeeMultiplier : Rat) : Prop :=
  inProtectedPeriod = true →
    specialNeed = true ∧ 1 ≤ repairFeeMultiplier ∧ repairFeeMultiplier ≤ 5 ∧
      (affectsTraffic = true → approved = true)

theorem protectedTrafficDigNeedsApproval (inPeriod special traffic approval : Bool)
    (multiplier : Rat) (hp : inPeriod = true) (ht : traffic = true)
    (h : nonEmergencyDigComplies inPeriod special traffic approval multiplier) :
    approval = true :=
  (h hp).2.2.2 ht

example : nonEmergencyDigComplies true true true true 5 := by
  intro _
  exact ⟨rfl, by decide, by decide, fun _ => rfl⟩
example : ¬ nonEmergencyDigComplies true true true false 5 := by
  intro h
  cases protectedTrafficDigNeedsApproval true true true false 5 rfl rfl h

/- 原文
第四十条　跨越、穿越公路修建桥梁或者架设、埋设管线等设施的，以及在公路用地范围内架设、埋设管线、电缆等设施的，应当事先经市交通行政管理部门或者区交通行政管理部门同意；影响交通安全的，还须征得公安交通管理部门的同意。
因公路改建、扩建需要拆除或者移动前款所述管线的，管线单位应当及时予以拆除、迁移。
-/

/- 第一款。对本款所列涉路设施建设，须事先取得交通行政管理部门同意；影响交通安全时还须取得公安交通管理部门同意。 -/
def facilityConsents (affectsTraffic transportConsent policeConsent : Bool) : Prop :=
  transportConsent = true ∧ (affectsTraffic = true → policeConsent = true)

theorem trafficAffectingFacilityNeedsBothConsents (affectsTraffic transport police : Bool)
    (ht : affectsTraffic = true) (h : facilityConsents affectsTraffic transport police) :
    transport = true ∧ police = true :=
  ⟨h.1, h.2 ht⟩

example : facilityConsents false true false := by
  exact ⟨rfl, by simp⟩
example : ¬ facilityConsents true true false := by
  intro h
  cases (trafficAffectingFacilityNeedsBothConsents true true false rfl h).2

end LocalLaw.«上海市».«本级».«上海市公路管理条例»
