import Std

/- 《河北省中医药条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
-/

namespace LocalLaw.«河北省».«本级».«河北省中医药条例»

/- 原文
第五条　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，发展和改革、教育、科学技术、工业和信息化、人力资源和社会保障、农业、文化、药品监督管理等有关部门在各自的职责范围内负责与中医药管理相关的工作。
-/

/- 第五条行政管理职责。县级以上中医药主管部门负责本行政区域的管理工作，有关部门在各自职责范围内负责相关工作 -/
inductive ArticleFiveOffice where
  | competentAuthority
  | relatedDepartment
  | other

def articleFiveDuty (office : ArticleFiveOffice)
    (countyOrAbove inTerritory inAssignedScope : Bool) : Bool :=
  countyOrAbove && inTerritory &&
    (match office with
    | .competentAuthority => true
    | .relatedDepartment => inAssignedScope
    | .other => false)

theorem relatedOfficeDutyIsTerritorial :
    articleFiveDuty .relatedDepartment true true true = true ∧
    ∀ inAssignedScope, articleFiveDuty .relatedDepartment true false inAssignedScope = false := by
  exact ⟨rfl, fun _ => rfl⟩

example : articleFiveDuty .competentAuthority true true false = true := rfl
example : articleFiveDuty .relatedDepartment true true false = false := rfl
example : articleFiveDuty .competentAuthority false true true = false := rfl

/- 原文
第七条　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。市级人民政府中医药主管部门对县级中医医疗机构合并、撤销或者改变其中医医疗性质的意见应当抄送省人民政府中医药主管部门。
-/

/- 第七条政府举办机构的行政变更。合并、撤销或改变中医医疗性质均须征求上一级主管部门意见；市级主管部门对县级机构此类变更的意见须抄送省级主管部门 -/
inductive ArticleSevenChange where
  | merge
  | close
  | changeNature
  | other
deriving DecidableEq

def articleSevenConsultation
    (governmentRun : Bool) (change : ArticleSevenChange) : Bool :=
  governmentRun && decide (change ≠ .other)

def articleSevenProvinceCopy (governmentRun countyInstitution municipalOpinion : Bool)
    (change : ArticleSevenChange) : Bool :=
  articleSevenConsultation governmentRun change && countyInstitution && municipalOpinion

theorem countyClosureRequiresConsultationAndCopy (change : ArticleSevenChange)
    (closure : change = .close) :
    articleSevenConsultation true change = true ∧
      articleSevenProvinceCopy true true true change = true := by
  subst change
  exact ⟨rfl, rfl⟩

example : articleSevenProvinceCopy true true true .changeNature = true := rfl
example : articleSevenProvinceCopy true false true .merge = false := rfl
example : articleSevenConsultation false .merge = false := rfl

end LocalLaw.«河北省».«本级».«河北省中医药条例»
