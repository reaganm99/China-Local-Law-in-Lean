import Std

/- 《辽宁省反走私综合治理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2015-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省反走私综合治理条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府反走私综合治理工作机构，负责本行政区域内反走私综合治理的组织、指导、协调、监督、检查等工作。
海关、海警、公安、工商、食品药品监督、烟草专卖、经济信息化、环保、交通、农业、林业、海洋渔业、外经贸、文化、税务、知识产权、检验检疫、海事、外汇等行政管理部门，按照各自职责，做好反走私综合治理工作。
乡（镇）人民政府、街道办事处应当支持和配合有关行政管理部门开展反走私综合治理工作，并指导村民委员会、居民委员会做好反走私综合治理的相关工作。
-/

/- 第三款的基层行政协作分工。乡镇人民政府和街道办事处配合有关行政管理部门，并指导村民委员会、居民委员会完成相关工作 -/
inductive LocalBody where
  | townshipGovernment
  | subdistrictOffice
  | residentsCommittee

inductive CooperationTask where
  | supportAdministrativeDepartments
  | guideVillageAndResidentsCommittees

def hasThirdParagraphDuty (body : LocalBody) (task : CooperationTask) : Bool :=
  match body, task with
  | .townshipGovernment, .supportAdministrativeDepartments
  | .townshipGovernment, .guideVillageAndResidentsCommittees
  | .subdistrictOffice, .supportAdministrativeDepartments
  | .subdistrictOffice, .guideVillageAndResidentsCommittees => true
  | .residentsCommittee, _ => false

theorem townshipAndSubdistrictShareDuties (task : CooperationTask) :
    hasThirdParagraphDuty .townshipGovernment task = true ∧
    hasThirdParagraphDuty .subdistrictOffice task = true := by
  cases task <;> decide

example : hasThirdParagraphDuty .subdistrictOffice .guideVillageAndResidentsCommittees = true := by decide
example : hasThirdParagraphDuty .residentsCommittee .guideVillageAndResidentsCommittees = false := by decide

/- 原文
第七条　省、市、县人民政府应当组织海关、工商、食品药品监督、外经贸、税务、检验检疫、外汇等行政管理部门，建立进出口企业诚信守法分类管理制度，将进出口企业诚信守法信息纳入企业信用档案信息系统，按照信用等级进行动态管理，防范走私行为的发生。
反走私综合治理工作机构应当指导进出口行业协会，建立健全行业自律机制，引导进出口企业依法建立和完善进出口经营管理制度，提高企业自律管理能力。
-/

/- 第一款的进出口企业信用分类管理。省市县人民政府组织有关部门建立分类制度、将诚信守法信息纳入企业信用档案，并按信用等级动态管理 -/
def coversCreditManagement (classification records dynamicByGrade : Bool) : Bool :=
  classification && records && dynamicByGrade

theorem creditManagementRequiresAllSteps (classification records dynamicByGrade : Bool) :
    coversCreditManagement classification records dynamicByGrade = true ↔
      classification = true ∧ records = true ∧ dynamicByGrade = true := by
  cases classification <;> cases records <;> cases dynamicByGrade <;> decide

example : coversCreditManagement true true true = true := by decide
example : coversCreditManagement true false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省反走私综合治理条例»
