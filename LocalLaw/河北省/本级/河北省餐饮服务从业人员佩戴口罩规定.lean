import Std

/- 《河北省餐饮服务从业人员佩戴口罩规定》
河北省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-05-27
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
-/

namespace LocalLaw.«河北省».«本级».«河北省餐饮服务从业人员佩戴口罩规定»

/- 原文
第二条　县级以上人民政府市场监督管理部门负责本规定的监督检查和执法工作。
县级以上人民政府卫生健康主管部门负责对餐饮服务从业人员佩戴口罩的宣传引导以及卫生健康防疫知识的科普工作。
县级以上人民政府商务主管部门按照职责指导行业协会共同做好餐饮服务从业人员佩戴口罩相关工作。
县级以上人民政府其他有关部门按照职责分工做好相关工作。
-/

/- 第二条第一款、第三款。县级以上人民政府市场监督管理部门负责监督检查和执法；商务主管部门按职责指导行业协会做好相关工作。 -/
inductive CateringOffice where
  | marketRegulation
  | commerce
  | other
  deriving DecidableEq

inductive CateringAdministrativeTask where
  | supervisionAndInspection
  | enforcement
  | guideIndustryAssociation
  deriving DecidableEq

def cateringAdministrativeAssignment (countyLevelOrAbove withinCommerceRemit : Bool)
    (office : CateringOffice) (task : CateringAdministrativeTask) : Bool :=
  countyLevelOrAbove && (match office, task with
    | .marketRegulation, .supervisionAndInspection
    | .marketRegulation, .enforcement => true
    | .commerce, .guideIndustryAssociation => withinCommerceRemit
    | _, _ => false)

theorem marketDepartmentInspectionAndEnforcement (withinCommerceRemit : Bool) :
    cateringAdministrativeAssignment true withinCommerceRemit .marketRegulation
      .supervisionAndInspection = true ∧
    cateringAdministrativeAssignment true withinCommerceRemit .marketRegulation
      .enforcement = true := ⟨rfl, rfl⟩

example : cateringAdministrativeAssignment true true .commerce .guideIndustryAssociation =
    true := rfl

example : cateringAdministrativeAssignment true false .commerce .guideIndustryAssociation =
    false := rfl

example : cateringAdministrativeAssignment false true .marketRegulation .enforcement =
    false := rfl

/- 原文
第八条　疫情期间，餐饮服务从业人员在工作期间应当按照国家和本省疫情防控要求佩戴口罩，未佩戴口罩或者未规范佩戴的，按照有关法律规定予以处罚。
-/

/- 第八条处罚转致。将是否依法定标准认定为未佩戴或未规范佩戴作为外部前提；疫情期间且在工作期间出现任一情形时，按有关法律规定处罚。 -/
def cateringPenaltyReferral (duringEpidemic duringWork noMaskFound improperMaskFound : Bool) :
    Bool :=
  duringEpidemic && duringWork && (noMaskFound || improperMaskFound)

theorem eitherFindingTriggersCateringPenaltyReferral :
    cateringPenaltyReferral true true true false = true ∧
    cateringPenaltyReferral true true false true = true := ⟨rfl, rfl⟩

example : cateringPenaltyReferral true true true true = true := rfl
example : cateringPenaltyReferral true true false false = false := rfl
example : cateringPenaltyReferral false true true false = false := rfl
example : cateringPenaltyReferral true false false true = false := rfl

end LocalLaw.«河北省».«本级».«河北省餐饮服务从业人员佩戴口罩规定»
