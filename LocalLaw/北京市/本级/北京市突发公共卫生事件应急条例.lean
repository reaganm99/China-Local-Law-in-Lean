import Std

/-
《北京市突发公共卫生事件应急条例》 · 2020年9月25日通过，自公布之日起施行
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
-/

namespace LocalLaw.«北京市».«突发公共卫生事件应急»

/- 原文
第十二条　市、区人民政府作出应对突发公共卫生事件的决定、命令，应当报本级人民代表大会常务委员会备案；突发公共卫生事件应急处置结束后，应当向本级人民代表大会常务委员会作出专项工作报告。
-/

-- 仅建模市、区政府备案和作出专项工作报告的触发条件。两个手续均以本级人大常委会为接收机关。
@[reducible]
def meetsLegislativeOversight
    (decisionOrOrderMade responseEnded filedWithStandingCommittee
      specialReportToStandingCommittee : Bool) : Prop :=
  (decisionOrOrderMade = true → filedWithStandingCommittee = true) ∧
  (responseEnded = true → specialReportToStandingCommittee = true)

theorem decisionAndEndRequireBothProcedures (filed reported : Bool) :
    meetsLegislativeOversight true true filed reported ↔
      filed = true ∧ reported = true := by
  simp [meetsLegislativeOversight]

example : meetsLegislativeOversight true true true true := by decide
example : ¬ meetsLegislativeOversight true true false true := by decide
example : ¬ meetsLegislativeOversight true true true false := by decide
example : meetsLegislativeOversight true false true false := by decide

end LocalLaw.«北京市».«突发公共卫生事件应急»


/- 《北京市突发公共卫生事件应急条例》
北京市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
-/

namespace LocalLaw.«北京市».«本级».«北京市突发公共卫生事件应急条例».Extra17

/- 原文
第十七条　本市构建多病种综合监测和症状监测网络，建立健全覆盖传染病专科医院，二级以上医疗卫生机构发热、呼吸、肠道门诊，社区卫生服务中心发热哨点门诊以及诊所、卫生室（所）、门诊部等基层医疗卫生机构和其他医疗卫生机构的突发公共卫生事件动态监测系统，加强对不明原因疾病和异常健康事件的监测；建设完善位于口岸、机场、火车站、长途客车站、学校、食品集中交易市场、物流仓储中心、零售药店、医疗和生活污水处理场站等场所的监测哨点；通过互联网医疗健康服务企业及其服务平台收集突发公共卫生事件相关信息。
-/

/- 突发公共卫生事件监测体系行政覆盖。本市建立覆盖条列医疗机构和重点公共场所的监测体系，并纳入互联网医疗健康平台的信息渠道 -/
def publicHealthEmergencyMonitoringCoverage (municipalPublicHealthProgram coveredMedicalInstitutions designatedPublicVenues platformInformationChannel : Bool) : Bool :=
  municipalPublicHealthProgram && coveredMedicalInstitutions && designatedPublicVenues && platformInformationChannel

theorem publicHealthEmergencyMonitoringCoverageBoundary :
    publicHealthEmergencyMonitoringCoverage true true true true = true ∧ publicHealthEmergencyMonitoringCoverage true true true false = false := by decide

example : publicHealthEmergencyMonitoringCoverage true true true true = true := by decide
example : publicHealthEmergencyMonitoringCoverage true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市突发公共卫生事件应急条例».Extra17
