import Std

/- 《儋州市东坡文化资源保护利用规定》
儋州市人民代表大会常务委员会 · 索引公布日 2025-06-05，施行日 2025-06-10
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
-/

namespace LocalLaw.«海南省».«儋州市».«儋州市东坡文化资源保护利用规定»

/- 原文
第五条　旅游文化主管部门负责对东坡文化资源的保护利用实施监督管理，发展改革、自然资源和规划、住房和城乡建设、生态环境、财政、城市管理、教育、公安、市场监督管理、应急管理、综合行政执法等职能部门按照各自职责做好东坡文化资源保护利用相关工作。
-/

/- 东坡文化资源保护利用的职责。旅游文化主管部门负责监督管理，其他所列职能部门按照各自职责负责相关工作 -/
inductive CultureAgency where
  | tourismCulture | listedFunctionalDepartment | other

def supervisesCultureResources (agency : CultureAgency) : Bool :=
  match agency with
  | .tourismCulture => true
  | _ => false

def handlesRelatedCultureWork (agency : CultureAgency) (withinAssignedDuties : Bool) : Bool :=
  match agency with
  | .listedFunctionalDepartment => withinAssignedDuties
  | _ => false

theorem relatedWorkDependsOnAssignedDuties :
    handlesRelatedCultureWork .listedFunctionalDepartment false = false := rfl

example : supervisesCultureResources .tourismCulture = true := by decide
example : supervisesCultureResources .listedFunctionalDepartment = false := by decide
example : handlesRelatedCultureWork .listedFunctionalDepartment true = true := by decide

/- 原文
第十三条　符合国家规定开放条件的东坡文化遗址遗迹，依法向社会公众开放。
-/

/- 东坡文化遗址遗迹向公众开放。开放义务以该遗址遗迹符合国家开放条件为前提，并应依法履行 -/
def publicOpeningCompliance (dongpoSite meetsNationalConditions opensLawfully : Bool) : Bool :=
  !(dongpoSite && meetsNationalConditions) || opensLawfully

theorem eligibleSitesMustOpenLawfully (opened : Bool) :
    publicOpeningCompliance true true opened = opened := rfl

example : publicOpeningCompliance true true true = true := by decide
example : publicOpeningCompliance true true false = false := by decide

end LocalLaw.«海南省».«儋州市».«儋州市东坡文化资源保护利用规定»
