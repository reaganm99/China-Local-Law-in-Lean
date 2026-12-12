import Std

/- 《浙江省松材线虫病防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2017-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
-/

namespace LocalLaw.«浙江省».«本级».«浙江省松材线虫病防治条例»

/- 原文
第五条　县级以上人民政府林业行政主管部门（以下简称林业行政主管部门）主管本行政区域内的松材线虫病防治工作。
住房和城乡建设（园林）、交通运输、民航、铁路、广播电影电视、工商、出入境检验检疫、电力、通信、邮政等部门和单位按照各自职责做好松材线虫病防治与检疫管理的相关工作。
-/

/- 行政区域内主管与部门分工。县级以上人民政府林业主管部门承担本行政区域内的主管职责，第二款列举的相关部门和单位按各自职责开展相关工作。 -/
def forestryLeadResponsibility (forestryDepartment countyOrHigher withinTerritory : Bool) : Bool :=
  forestryDepartment && countyOrHigher && withinTerritory

theorem forestryLeadRequiresLocalScope (forestryDepartment countyOrHigher : Bool) :
    forestryLeadResponsibility forestryDepartment countyOrHigher false = false := by
  cases forestryDepartment <;> cases countyOrHigher <;> rfl

example : forestryLeadResponsibility true true true = true := by decide
example : forestryLeadResponsibility true false true = false := by decide

/- 原文
第六条　省、市、县（区）森林病虫害防治检疫机构（以下简称防治检疫机构）具体负责本行政区域内松材线虫病的检疫、检查、疫情监测、除治方案设计与技术指导以及相关监督管理工作。
-/

/- 相关监督管理的机构与辖区。省、市、县（区）的防治检疫机构具体负责本行政区域内相关监督管理工作。 -/
inductive InstitutionLevel where
  | province | municipality | countyOrDistrict | other

def localInstitutionSupervision (level : InstitutionLevel)
    (designatedInstitution withinTerritory : Bool) : Bool :=
  match level with
  | .province | .municipality | .countyOrDistrict => designatedInstitution && withinTerritory
  | .other => false

theorem countyInstitutionSupervisionBounded :
    localInstitutionSupervision .countyOrDistrict true true = true ∧
    localInstitutionSupervision .countyOrDistrict true false = false := ⟨rfl, rfl⟩

example : localInstitutionSupervision .province true true = true := by decide
example : localInstitutionSupervision .municipality false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省松材线虫病防治条例»
