import Std

/- 《广安市市容环境卫生条例》
广安市人民代表大会常务委员会 · 索引公布日 2019-12-03，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
-/

namespace LocalLaw.«四川省».«广安市».«广安市市容环境卫生条例»

/- 原文
第四条　市、县级人民政府城市管理行政执法、住房和城乡建设主管部门（以下统称市容环境卫生主管部门）按照职责分工，主管本行政区域内市容环境卫生工作。
市、县级人民政府发展改革、教体、公安、民政、财政、城乡规划、生态环境、交通运输、水务、商务、旅游、卫生健康、市场监督管理、邮政等部门，按照各自职责，依法管理市容环境卫生工作。
-/

/- 第一款。市、县级市容环境卫生主管部门按职责分工主管本行政区域的工作。 -/
def sanitationJurisdictionApplies (competentDepartment withinArea assignedDuty : Bool) : Bool :=
  competentDepartment && withinArea && assignedDuty

theorem sanitationJurisdiction (competentDepartment withinArea assignedDuty : Bool) (h : withinArea = false) :
    sanitationJurisdictionApplies competentDepartment withinArea assignedDuty = false := by
  simp [sanitationJurisdictionApplies, *]

example : sanitationJurisdictionApplies true true true = true := by decide
example : sanitationJurisdictionApplies true false true = false := by decide

/- 原文
第十三条　城市主、次干道临街建（构）筑物及设施所有权人或者管理人，应当按照城市容貌标准定期清洗或者粉刷、修饰建（构）筑物及设施外立面，出现破损、污渍的，及时整修、清洁。
-/

/- 外立面及时整修、清洁。主次干道临街建构筑物及设施的所有权人或管理人，遇外立面破损或污渍须及时整修、清洁。 -/
def facadePromptMaintenanceApplies (frontage owner manager damaged stained : Bool) : Bool :=
  frontage && (owner || manager) && (damaged || stained)

theorem facadePromptMaintenance (frontage owner manager damaged stained : Bool) (h : frontage = true) (hm : manager = true) (hs : stained = true) :
    facadePromptMaintenanceApplies frontage owner manager damaged stained = true := by
  simp [facadePromptMaintenanceApplies, *]

example : facadePromptMaintenanceApplies true false true false true = true := by decide
example : facadePromptMaintenanceApplies false true false true false = false := by decide

/- 原文
第四十一条　本条例所称的主、次干道的范围，由市、县级人民政府按照城市道路标准划定并公告。
-/

/- 主次干道划定并公告。市、县级人民政府按城市道路标准划定主次干道范围并公告。 -/
def roadScopePublishedApplies (localGovernment byRoadStandard announced : Bool) : Bool :=
  localGovernment && byRoadStandard && announced

theorem roadScopePublished (localGovernment byRoadStandard announced : Bool) (h : announced = false) :
    roadScopePublishedApplies localGovernment byRoadStandard announced = false := by
  simp [roadScopePublishedApplies, *]

example : roadScopePublishedApplies true true true = true := by decide
example : roadScopePublishedApplies true true false = false := by decide

end LocalLaw.«四川省».«广安市».«广安市市容环境卫生条例»
