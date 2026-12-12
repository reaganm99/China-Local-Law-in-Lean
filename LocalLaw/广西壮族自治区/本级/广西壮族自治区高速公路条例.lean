import Std

/- 《广西壮族自治区高速公路条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区高速公路条例»

/- 原文
第十二条　高速公路建设项目竣工后，应当按照国家有关规定进行验收；未经验收或者验收不合格的，不得交付使用。
因修建高速公路需要对原有的道路、设施进行重建、改建或者扩建的，建设单位应当在交工验收合格后交原管理单位管理，并在竣工验收合格后向原管理单位办理移交手续。
-/

/- 因高速公路修建而重建、改建或扩建的原有道路及设施。交工验收合格后交原管理单位管理，竣工验收合格后向原管理单位办理移交手续。 -/
def originalFacilityDuties (completionInspection finalInspection : Bool) : Bool × Bool :=
  (completionInspection, finalInspection)

theorem handover_for_management_precedes_final_transfer
    (completionInspection finalInspection : Bool)
    (hCompletion : completionInspection = true) (hFinal : finalInspection = false) :
    originalFacilityDuties completionInspection finalInspection = (true, false) := by
  simp [originalFacilityDuties, hCompletion, hFinal]

example : originalFacilityDuties true true = (true, true) := by decide
example : originalFacilityDuties false false = (false, false) := by decide

/- 原文
第十九条　高速公路经营者应当加强服务区、停车区的日常管理，保持设施完好和环境整洁卫生，提供优质、安全、便捷、文明的服务。
高速公路经营者不得擅自关闭服务区、停车区。确需关闭的，应当报告高速公路管理机构和公安机关交通管理部门，并及时向社会公告。
进入服务区、停车区的车辆应当按照标志在规定的区域内停放。禁止在服务区、停车区内转驳货物或者转运旅客，法律法规另有规定的除外。
-/

/- 高速公路服务区、停车区关闭。确需关闭的，应向高速公路管理机构与公安机关交通管理部门报告，并及时向社会公告。 -/
def serviceAreaClosureComplies
    (necessary highwayAuthorityReport trafficPoliceReport timelyPublicNotice : Bool) : Bool :=
  necessary && highwayAuthorityReport && trafficPoliceReport && timelyPublicNotice

theorem closure_requires_traffic_police_report
    (necessary highwayAuthorityReport timelyPublicNotice : Bool) :
    serviceAreaClosureComplies necessary highwayAuthorityReport false timelyPublicNotice = false := by
  simp [serviceAreaClosureComplies]

example : serviceAreaClosureComplies true true true true = true := by decide
example : serviceAreaClosureComplies true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区高速公路条例»
