import Std

/- 《果洛藏族自治州全域无垃圾管理条例》
果洛藏族自治州人民代表大会常务委员会 · 索引公布日 2026-08-20，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州全域无垃圾管理条例»

/- 原文
第七条　县住房和城乡建设主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，结合城镇社会经济发展现状和环保产业布局，制定城乡生活垃圾治理规划，统筹安排城乡生活垃圾收集、处置设施的布局、用地和规模，报县人民政府批准后实施，并向社会公布。县人民政府批准前应当征求相关单位、社会公众等的意见建议。
任何单位、组织和个人不得擅自变更规划或者占用、改变规划土地用途。
-/

/- 县级城乡生活垃圾治理规划审批程序。县人民政府批准前应征求相关单位和社会公众等意见，规划经批准后实施并向社会公布。 -/
def planProcedureComplete (consultedBeforeApproval countyApproved published : Bool) : Bool :=
  consultedBeforeApproval && countyApproved && published

theorem county_approval_without_publication_is_incomplete (consultedBeforeApproval : Bool) :
    planProcedureComplete consultedBeforeApproval true false = false := by
  simp [planProcedureComplete]

example : planProcedureComplete true true true = true := rfl
example : planProcedureComplete false true true = false := rfl

/- 原文
第二十五条　州、县人民政府应当向社会公布举报和投诉电话、信箱和电子邮件地址，依法处理有关生活垃圾管理方面的举报和投诉。
举报违反生活垃圾管理行为，查证属实的，对举报人给予奖励。具体办法由各县人民政府制定并向社会公布。
-/

/- 查实生活垃圾管理违法举报的奖励。对举报违反生活垃圾管理行为且查证属实的举报人给予奖励，具体办法由各县人民政府制定并公布。 -/
def reportTriggersReward (reportsWasteManagementViolation verified : Bool) : Bool :=
  reportsWasteManagementViolation && verified

theorem unverified_report_does_not_trigger_reward (reportsWasteManagementViolation : Bool) :
    reportTriggersReward reportsWasteManagementViolation false = false := by
  simp [reportTriggersReward]

example : reportTriggersReward true true = true := rfl
example : reportTriggersReward false true = false := rfl

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州全域无垃圾管理条例»


/- 《果洛藏族自治州全域无垃圾管理条例》
果洛藏族自治州人民代表大会常务委员会 · 索引公布日 2026-08-20，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州全域无垃圾管理条例».Extra15

/- 原文
第十五条　依法禁止和限制生产、销售、使用不可降解塑料袋等一次性塑料制品，鼓励、引导减少使用和积极回收一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。
-/

/- 一次性塑料制品的依法禁止和限制。对不可降解塑料袋等依法禁止限制生产销售使用，鼓励减量回收和替代 -/
def singleUsePlasticLimitations (coveredSingleUsePlastic statutoryBanOrRestriction production sale use : Bool) : Bool :=
  coveredSingleUsePlastic && statutoryBanOrRestriction && (production || sale || use)

theorem singleUsePlasticLimitationsBoundary :
    singleUsePlasticLimitations true true true true true = true ∧ singleUsePlasticLimitations true false true true true = false := by decide

example : singleUsePlasticLimitations true true true true true = true := by decide
example : singleUsePlasticLimitations true false true true true = false := by decide

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州全域无垃圾管理条例».Extra15
