import Std

/- 《邯郸市水资源管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市水资源管理条例»

/- 原文
第十一条　取水单位或者个人的取水申请经审批机关批准后，方可建设取水工程或者设施。承建单位必须在申请取水单位取得取水申请批准文件后，方可按规定施工。
-/

/- 取水工程承建施工。承建单位施工须以取水申请单位已经取得取水申请批准文件并依规定施工为条件 -/
def contractorMayBuild (approvalDocumentObtained constructionConforms : Bool) : Bool :=
  approvalDocumentObtained && constructionConforms

theorem constructionRequiresApprovalDocument (constructionConforms : Bool) :
    contractorMayBuild false constructionConforms = false := by
  cases constructionConforms <;> decide

example : contractorMayBuild true true = true := by decide
example : contractorMayBuild true false = false := by decide

/- 原文
第十六条　纳入计划管理的用水单位应当于每月10日前向水行政主管部门报送上月供水量和实际用水量，水行政主管部门应当按季度对纳入计划管理的用水单位实行考核。
-/

/- 计划管理用水单位月报。纳入计划管理的用水单位须在每月10日前报送上月供水量及实际用水量 -/
def monthlyReportMeetsRequirement
    (underPlan : Bool) (reportDay : Nat) (suppliedVolume actualVolume : Bool) : Bool :=
  !underPlan || (decide (reportDay < 10) && suppliedVolume && actualVolume)

theorem dayTenMissesDeadline :
    monthlyReportMeetsRequirement true 10 true true = false := by decide

example : monthlyReportMeetsRequirement true 9 true true = true := by decide
example : monthlyReportMeetsRequirement true 9 true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市水资源管理条例»
