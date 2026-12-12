import Std

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州农民工人身损害救助服务条例»

/- 原文
第七条　实行农民工人身损害救助服务申请首问负责制。各级人民政府及有关部门和单位直接收到申请人救助服务申请的，应当予以登记，并按照下列规定作出处理：
（一）属于本部门、本单位救助服务职责范围的，应当及时受理并组织开展救助服务；
（二）属于其他有关部门、单位职责范围的，应当移送人力资源和社会保障部门，人力资源和社会保障部门应当在5个工作日内受理、分流、转办。
-/

/- 直接收到申请时的登记和分流。按职责归属区分受理与移送，移送后人社部门有五个工作日办理 -/
def directApplicationCompliant
    (registered ownDuty timelyService referred routed : Bool)
    (routingWorkdays : Nat) : Prop :=
  registered = true ∧
    (if ownDuty then timelyService = true
     else referred = true ∧ routed = true ∧ routingWorkdays ≤ 5)

theorem transferWithinFive (registered timelyService referred routed : Bool) (days : Nat)
    (h : directApplicationCompliant registered false timelyService referred routed days) :
    days ≤ 5 := h.2.2.2

example : directApplicationCompliant true false false true true 5 := by
  unfold directApplicationCompliant
  decide

example : ¬ directApplicationCompliant true false false true true 6 := by
  unfold directApplicationCompliant
  decide

/- 原文
第八条　接到分流承办救助服务申请的部门、单位，对属于本部门、本单位职责范围的，应当在30日内或者在有关法律法规规定的期限内组织开展救助服务，并向转办的人力资源和社会保障部门书面报送情况；对不属于本部门、本单位职责范围的，应当自收到申请之日起3个工作日内提出异议，并说明理由。由转办的人力资源和社会保障部门报请县级以上人民政府明确办理单位。
-/

/- 分流承办后的期限与反馈。职责范围内按适用期限开展并书面反馈，职责范围外三工作日内说明异议理由 -/
def routedApplicationCompliant (ownDuty : Bool) (statutoryDays : Option Nat)
    (serviceDays objectionWorkdays : Nat)
    (writtenReport objected explained referredForDesignation : Bool) : Prop :=
  if ownDuty then serviceDays ≤ statutoryDays.getD 30 ∧ writtenReport = true
  else objectionWorkdays ≤ 3 ∧ objected = true ∧ explained = true ∧
    referredForDesignation = true

theorem defaultServiceDeadline (days objectionDays : Nat)
    (reported objected explained referred : Bool)
    (h : routedApplicationCompliant true none days objectionDays
      reported objected explained referred) :
    days ≤ 30 ∧ reported = true := h

example : routedApplicationCompliant true (some 40) 38 0 true false false false := by
  unfold routedApplicationCompliant
  decide

example : ¬ routedApplicationCompliant false none 0 4 false true true true := by
  unfold routedApplicationCompliant
  decide

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州农民工人身损害救助服务条例»
