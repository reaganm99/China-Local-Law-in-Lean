import Std

/- 《嘉兴市全民健身服务保障条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2023-04-18，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市全民健身服务保障条例»

/- 原文
第十条　实行全民健身设施管理人制度。
全民健身设施管理人按照下列规定确定：
（一）政府出资建设的，政府及其有关部门确定的单位为管理人；
（二）社会力量投资的，产权人或者由其确定的单位为管理人；
（三）社会捐赠的，受捐赠单位为管理人；
（四）居民住宅区配套的，业主为管理人，委托物业服务人的，物业服务人为管理人；
（五）村集体出资建设的，村民委员会为管理人。
按照前款规定不能确定管理人的，由体育主管部门会同所在地的镇人民政府、街道办事处确定。
-/

/- 居民住宅区配套设施的管理人及兜底确定。居民住宅区配套设施原则上由业主管理，委托物业服务人的由物业服务人管理。前款无法确定管理人的，由体育主管部门会同属地镇人民政府或街道办事处确定。 -/
inductive ResidentialFacilityManager where
  | owners
  | entrustedPropertyService
  | designatedWithLocalAuthority
  deriving DecidableEq

def residentialFacilityManager (determinableUnderListedRules entrustedPropertyService : Bool) :
    ResidentialFacilityManager :=
  if !determinableUnderListedRules then .designatedWithLocalAuthority
  else if entrustedPropertyService then .entrustedPropertyService
  else .owners

theorem entrusted_property_service_manages :
    residentialFacilityManager true true = .entrustedPropertyService := by rfl

example : residentialFacilityManager true false = .owners := by decide
example : residentialFacilityManager false false = .designatedWithLocalAuthority := by decide
example : residentialFacilityManager true false ≠ .entrustedPropertyService := by decide

/- 原文
第二十六条　违反本条例第十三条规定，学校未按照规定开放体育设施的，由教育主管部门责令限期改正；逾期不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。
-/

/- 学校未按第十三条开放体育设施的处理。违反第十三条的，由教育主管部门责令限期改正。超过限期仍未改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。 -/
def schoolOpeningCorrectionRequired (violatesArticle13 : Bool) : Bool := violatesArticle13

def schoolOpeningDisciplineRequired
    (violatesArticle13 deadlinePassed remainsUncorrected accountablePerson : Bool) : Bool :=
  violatesArticle13 && deadlinePassed && remainsUncorrected && accountablePerson

theorem no_discipline_without_uncorrected_deadline (responsible : Bool) :
    schoolOpeningDisciplineRequired true true false responsible = false ∧
    schoolOpeningDisciplineRequired true false true responsible = false := by
  simp [schoolOpeningDisciplineRequired]

example : schoolOpeningDisciplineRequired true true true true = true := by decide
example : schoolOpeningDisciplineRequired true true true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市全民健身服务保障条例»
