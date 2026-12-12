import Std

/- 《南京市燃气管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
-/

namespace LocalLaw.«江苏省».«南京市».«南京市燃气管理条例»

/- 原文
第二十八条　房屋所有权人为房屋燃气使用安全责任人。房屋所有权人与使用人、管理人不一致的，使用人、管理人应当依法承担房屋燃气使用安全责任。
房屋燃气使用安全责任人出租房屋应当保证交付房屋的燃气设施设备符合安全管理规定，并承担燃气设施设备的维护、维修和更新改造责任，承租人应当承担日常燃气使用安全责任，房屋租赁合同另有约定的除外。
-/

/- 出租房屋的燃气责任分配。出租人应保证交付时燃气设施设备合规，并按默认分工承担设施设备维护、维修和更新改造责任，承租人承担日常使用安全责任，合同另有约定的除外。 -/
def tenantDefaultDailyResponsibility (rented separatelyAgreed : Bool) : Bool :=
  rented && !separatelyAgreed

theorem defaultTenantDutyUnlessAgreedOtherwise (separatelyAgreed : Bool) :
    tenantDefaultDailyResponsibility true separatelyAgreed = !separatelyAgreed := by
  rfl

example : tenantDefaultDailyResponsibility true false = true := by decide
example : tenantDefaultDailyResponsibility true true = false := by decide

/- 原文
第二十九条　在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，应当与燃气经营者共同制定燃气设施保护方案，采取相应的安全保护措施。
-/

/- 燃气设施保护范围内可能影响设施安全的作业。作业在保护范围内且可能影响设施安全的，有关单位应与燃气经营者共同制定保护方案并采取相应安全保护措施。 -/
def protectionRequirementsMet
    (inProtectionArea mayAffectSafety jointPlan protectiveMeasures : Bool) : Bool :=
  !(inProtectionArea && mayAffectSafety) || (jointPlan && protectiveMeasures)

theorem coveredWorkRequiresBothProtections (jointPlan protectiveMeasures : Bool) :
    protectionRequirementsMet true true jointPlan protectiveMeasures =
      (jointPlan && protectiveMeasures) := by
  rfl

example : protectionRequirementsMet true true true true = true := by decide
example : protectionRequirementsMet true true true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市燃气管理条例»
