import Std

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-07-29
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城镇生活垃圾管理条例»

/- 原文
第四条　县级以上人民政府应当加强对城镇生活垃圾管理工作的领导，建立城镇生活垃圾分类工作协调机制，完善城镇生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，加强生活垃圾分类管理能力建设，推动城镇生活垃圾减量化、资源化、无害化，所需工作经费纳入本级财政预算。
镇人民政府、街道办事处负责本辖区内城镇生活垃圾源头减量、分类投放、收集的宣传、监督等日常管理工作。
-/

/- 第一款县级以上人民政府的协调、管理体系和预算职责。管理体系按分类投放、收集、运输和处理四个环节检查，并核对协调机制及本级财政预算。 -/
def wasteManagementPlan (coordination sorting collection transport treatment localBudget : Bool) : Bool :=
  coordination && sorting && collection && transport && treatment && localBudget

theorem wastePlanIncludesCollectionTransportAndBudget
    (coordination sorting collection transport treatment localBudget : Bool)
    (h : wasteManagementPlan coordination sorting collection transport treatment localBudget = true) :
    collection = true ∧ transport = true ∧ localBudget = true := by
  simp [wasteManagementPlan, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.2⟩

example : wasteManagementPlan true true true true true true = true := by decide
example : wasteManagementPlan true true true true true false = false := by decide

/- 原文
第十二条　任何单位和个人有权对违反城镇生活垃圾管理规定的行为进行举报和投诉。
县级以上人民政府环境卫生主管部门和其他负有管理职责的部门应当向社会公布举报和投诉方式，受理有关城镇生活垃圾管理方面的举报和投诉，并及时办理。
-/

/- 第二款举报投诉办理。县级以上环境卫生主管部门和其他负有管理职责的部门应公布渠道、受理举报投诉并及时办理。 -/
def complaintProcedure (channelsPublished accepted timelyHandled : Bool) : Bool :=
  channelsPublished && accepted && timelyHandled

theorem complaintIntakeStillRequiresTimelyHandling (timelyHandled : Bool) :
    complaintProcedure true true timelyHandled = timelyHandled := by
  rfl

example : complaintProcedure true true true = true := by decide
example : complaintProcedure true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城镇生活垃圾管理条例»
