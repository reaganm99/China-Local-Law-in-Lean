import Std

/- 《临沂市健康乡村条例》
临沂市人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市健康乡村条例»

/- 原文
第四十一条　乡镇卫生院（社区卫生服务中心）、村卫生室应当对农村地区慢性非传染性疾病及其致病危险因素开展监测、调查和综合防控干预，及时发现高危人群，为患者和高危人群提供诊疗、早期干预、随访管理和健康教育等服务。
-/

/- 卫生服务机构的健康教育职责。乡镇卫生院（社区卫生服务中心）和村卫生室应为患者和高危人群提供健康教育服务 -/
def healthEducationDutyMet
    (isCoveredFacility educatesPatients educatesHighRiskGroup : Bool) : Bool :=
  !isCoveredFacility || (educatesPatients && educatesHighRiskGroup)

theorem bothGroupsNeedHealthEducation (educatesPatients educatesHighRiskGroup : Bool) :
    healthEducationDutyMet true educatesPatients educatesHighRiskGroup = true ↔
      educatesPatients = true ∧ educatesHighRiskGroup = true := by
  cases educatesPatients <;> cases educatesHighRiskGroup <;> simp [healthEducationDutyMet]

example : healthEducationDutyMet true true true = true := by decide
example : healthEducationDutyMet true true false = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市健康乡村条例»
