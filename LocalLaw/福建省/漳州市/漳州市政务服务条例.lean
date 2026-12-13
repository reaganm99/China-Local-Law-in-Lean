import Std

/- 《漳州市政务服务条例》
漳州市人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市政务服务条例»

/- 原文
第十六条　乡（镇、街道）便民服务中心提供就近集中办理劳动就业、社会救助、计划生育、社会福利、医疗保障、养老服务、涉农补贴、户籍管理、市场管理、农村村民住宅建设等与群众生产生活密切相关的政务服务事项，具备条件的可以由村（居）便民服务站代办。
-/

/- 第十六条代办规则。代办限于与群众生产生活密切相关且具备代办条件的政务服务事项 -/
def article16_stationMayHandle (closelyRelatedService handlingConditionsMet : Bool) : Bool :=
  closelyRelatedService && handlingConditionsMet

theorem article16_noHandlingWithoutConditions (closelyRelatedService : Bool) :
    article16_stationMayHandle closelyRelatedService false = false := by
  simp [article16_stationMayHandle]

example : article16_stationMayHandle true true = true := by decide
example : article16_stationMayHandle true false = false := by decide
example : article16_stationMayHandle false true = false := by decide

/- 原文
第十七条　政务服务中心应当结合实际，为申请人提供以下便利服务：
（一）为军人、老弱病残孕等群体优先提供绿色通道服务；
（二）对确实行动不便的群众，提供上门服务；
（三）合理提供错时、延时、预约和节假日等服务。
-/

/- 第十七条第一、二项。政务服务中心结合实际对相关群体优先提供绿色通道，对确实行动不便的申请人提供上门服务 -/
def article17_convenienceServices
    (applicant priorityGroup genuinelyMobilityImpaired : Bool) : Bool × Bool :=
  (applicant && priorityGroup, applicant && genuinelyMobilityImpaired)

theorem article17_bothServices (priorityGroup genuinelyMobilityImpaired : Bool)
    (hPriority : priorityGroup = true) (hMobility : genuinelyMobilityImpaired = true) :
    article17_convenienceServices true priorityGroup genuinelyMobilityImpaired = (true, true) := by
  simp [article17_convenienceServices, hPriority, hMobility]

example : article17_convenienceServices true true true = (true, true) := by decide
example : article17_convenienceServices true true false = (true, false) := by decide
example : article17_convenienceServices false true true = (false, false) := by decide

end LocalLaw.«福建省».«漳州市».«漳州市政务服务条例»


/- 《漳州市政务服务条例》
漳州市人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市政务服务条例».Extra15

/- 原文
第十五条　探索推进一业一证审批模式改革，除法律、法规另有规定外，将一个行业准入涉及的多张许可证整合为一张行业综合许可证，并由市、县（区）人民政府确定一个部门发放。
-/

/- 一业一证审批模式改革中涉及多张许可证的行业准入。无另行法律或法规规定时，探索将多张许可证整合为一张行业综合许可证，并由市或县（区）人民政府确定一个发放部门。 -/
inductive DesignatingGovernment where
  | city
  | countyOrDistrict
  deriving DecidableEq

def integratedIssuancePlan (entryLicenses : Nat) (otherLaw otherRegulation : Bool)
    (government : DesignatingGovernment) : Option (Nat × Nat × DesignatingGovernment) :=
  if 1 < entryLicenses && !otherLaw && !otherRegulation then
    some (1, 1, government)
  else
    none

theorem reform_eligible_without_other_provisions (entryLicenses : Nat)
    (government : DesignatingGovernment) (h : 1 < entryLicenses) :
    integratedIssuancePlan entryLicenses false false government = some (1, 1, government) := by
  simp [integratedIssuancePlan, h]

example : integratedIssuancePlan 2 false false .city = some (1, 1, .city) := by decide
example : integratedIssuancePlan 4 false false .countyOrDistrict =
    some (1, 1, .countyOrDistrict) := by decide
example : integratedIssuancePlan 1 false false .city = none := by decide
example : integratedIssuancePlan 2 true false .city = none := by decide
example : integratedIssuancePlan 2 false true .countyOrDistrict = none := by decide

end LocalLaw.«福建省».«漳州市».«漳州市政务服务条例».Extra15
