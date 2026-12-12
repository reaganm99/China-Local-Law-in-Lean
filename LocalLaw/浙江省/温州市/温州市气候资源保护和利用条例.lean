import Std

/- 《温州市气候资源保护和利用条例》
温州市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
-/

namespace LocalLaw.«浙江省».«温州市».«温州市气候资源保护和利用条例»

/- 原文
第十六条　在开发区（园区）和其他有条件的区域推行区域气候可行性论证，由市人民政府组织对该区域内的气候可行性论证开展区域评估，区域内符合条件的建设项目可以不再单独组织气候可行性论证。
-/

/- 区域内建设项目免于单独论证。在已开展气候可行性区域评估的范围内，符合条件的建设项目可免于单独组织论证 -/
def mayOmitSeparateAssessment (inAssessedArea qualifies : Bool) : Bool :=
  inAssessedArea && qualifies

theorem ineligibleProjectCannotUseRegionalAssessment (inAssessedArea : Bool) :
    mayOmitSeparateAssessment inAssessedArea false = false := by
  cases inAssessedArea <;> rfl

example : mayOmitSeparateAssessment true true = true := rfl
example : mayOmitSeparateAssessment false true = false := rfl

/- 原文
第十八条　市、县（市、区）气象主管机构会同文化旅游、自然资源和规划等部门发布气候旅游指引、气候康养指数等信息。
市、县（市、区）文化旅游主管部门应当综合利用气候资源调查成果，鼓励、引导有关经营主体合理利用天气景观、气候环境、人文气象等资源，发展特色旅游产业。
-/

/- 第一款气候旅游信息的联合发布。将市、县（市、区）两级及条文列明的协作部门纳入发布方式核对 -/
inductive PublicationLevel where
  | city
  | countyLevel
  | other

def usesStatedPublicationProcess (level : PublicationLevel)
    (ledByMeteorologicalAuthority withTourism withPlanning : Bool) : Bool :=
  match level with
  | .city | .countyLevel => ledByMeteorologicalAuthority && withTourism && withPlanning
  | .other => false

theorem publicationNeedsPlanningCollaboration (level : PublicationLevel)
    (ledByMeteorologicalAuthority withTourism : Bool) :
    usesStatedPublicationProcess level ledByMeteorologicalAuthority withTourism false = false := by
  cases level <;> cases ledByMeteorologicalAuthority <;> cases withTourism <;> rfl

example : usesStatedPublicationProcess .countyLevel true true true = true := rfl
example : usesStatedPublicationProcess .city true false true = false := rfl
example : usesStatedPublicationProcess .other true true true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市气候资源保护和利用条例»
