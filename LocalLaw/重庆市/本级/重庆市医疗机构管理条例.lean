import Std

/- 《重庆市医疗机构管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
-/

namespace LocalLaw.«重庆市».«本级».«重庆市医疗机构管理条例»

/- 原文
第三条　 医疗机构以救死扶伤，防病治病，为公民的健康服务为宗旨。
医疗机构应当使用适宜的诊疗技术和药物，因病施治，防止过度医疗。
-/

/- 医疗机构宗旨。以救死扶伤、防病治病和为公民健康服务为宗旨。 -/
def medicalInstitutionMission (saveAndAid preventAndTreat serveCitizensHealth : Bool) : Bool :=
  saveAndAid && preventAndTreat && serveCitizensHealth

theorem medicalInstitutionMission_requiresHealthService (saveAndAid preventAndTreat : Bool) :
    medicalInstitutionMission saveAndAid preventAndTreat false = false := by
  simp [medicalInstitutionMission]

example : medicalInstitutionMission true true true = true := by decide
example : medicalInstitutionMission true false true = false := by decide

/- 原文
第三十四条　医疗机构开展医疗技术临床应用应当遵循科学、安全、规范、有效、经济、符合伦理的原则，严格执行医疗技术准入制度和医疗技术操作规程，预防医疗差错和医疗事故的发生。
-/

/- 准入制度和应用原则。适用时应执行技术准入制度，并符合科学、安全、规范、有效、经济与伦理原则。 -/
def clinicalGovernance
    (applies admission scientific safe standard effective economical ethical : Bool) : Bool :=
  !applies || (admission && scientific && safe && standard && effective && economical && ethical)

theorem clinicalGovernance_requiresAdmission
    (scientific safe standard effective economical ethical : Bool) :
    clinicalGovernance true false scientific safe standard effective economical ethical = false := by
  rfl

example : clinicalGovernance true true true true true true true true = true := by decide
example : clinicalGovernance true true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市医疗机构管理条例»
