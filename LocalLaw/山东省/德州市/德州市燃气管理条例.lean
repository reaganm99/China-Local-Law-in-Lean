import Std

/- 《德州市燃气管理条例》
德州市人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
-/

namespace LocalLaw.«山东省».«德州市».«德州市燃气管理条例»

/- 原文
第四条　市、县（市、区）人民政府确定的部门（以下称燃气管理部门）负责本行政区域内的燃气管理工作，对燃气的工程建设、供应保障、经营服务、使用安全、设施保护等进行监督检查，组织开展燃气行业安全隐患排查整治。
发展改革、教育、工业和信息化、公安、民政、财政、自然资源、交通运输、商务、文化和旅游、卫生健康、应急管理、审批服务、市场监管等部门以及消防救援机构按照职责，做好燃气管理相关工作。
-/

/- 燃气管理职责的政府指定与行政区域。以本行政区域人民政府指定该部门为本条的主管职责条件 -/
def gasManagementRemit (designatedByLocalGovernment inJurisdiction : Bool) : Bool :=
  designatedByLocalGovernment && inJurisdiction

theorem gasRemitRequiresLocalJurisdiction (designated : Bool) :
    gasManagementRemit designated false = false := by
  simp [gasManagementRemit]

example : gasManagementRemit true true = true := by decide
example : gasManagementRemit true false = false := by decide

end LocalLaw.«山东省».«德州市».«德州市燃气管理条例»
