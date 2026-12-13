import Std

/- 《重庆市爱国卫生条例》
重庆市人民代表大会常务委员会 · 索引公布日 2003-05-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
-/

namespace LocalLaw.«重庆市».«本级».«重庆市爱国卫生条例»

/- 原文
第二条　爱国卫生工作是指以强化公共卫生意识，预防和控制疾病，减少危害健康因素，改善环境卫生，倡导文明卫生习惯，提高人民健康水平为目的，由政府组织、全社会参与的社会卫生活动。
-/

/- 组织参与和目的。政府组织、全社会参与，且具有条文明列的公共卫生目的。 -/
def patrioticHealth (governmentOrganized societyParticipates publicHealthPurposes : Bool) : Bool :=
  governmentOrganized && societyParticipates && publicHealthPurposes

theorem patrioticHealth_requiresGovernment (participates purposes : Bool) :
    patrioticHealth false participates purposes = false := by
  rfl

example : patrioticHealth true true true = true := by decide
example : patrioticHealth true false true = false := by decide

/- 原文
第四条　爱国卫生工作实行政府组织，属地管理，单位负责，全民参与，科学治理，社会监督的原则。
-/

/- 工作原则。工作同时实行政府组织、属地管理、单位负责、全民参与、科学治理和社会监督。 -/
def healthGovernance (government territorial unit publicParticipation scientific oversight : Bool) : Bool :=
  government && territorial && unit && publicParticipation && scientific && oversight

theorem healthGovernance_requiresOversight
    (government territorial unit publicParticipation scientific : Bool) :
    healthGovernance government territorial unit publicParticipation scientific false = false := by
  simp [healthGovernance]

example : healthGovernance true true true true true true = true := by decide
example : healthGovernance true false true true true true = false := by decide

/- 原文
第十五条　医疗卫生机构、生物制品厂、屠宰场等产生有毒、有害废弃物的单位，必须进行无害化处理。
-/

/- 单位义务。产生有毒有害废弃物的单位负有无害化处理义务，处理要求的满足情况作为输入。 -/
def hazardousWasteCompliance (generatesCoveredWaste fulfilledTreatmentDuty : Bool) : Bool :=
  !generatesCoveredWaste || fulfilledTreatmentDuty

theorem hazardousWasteCompliance_unfulfilled :
    hazardousWasteCompliance true false = false := by
  decide

example : hazardousWasteCompliance true true = true := by decide
example : hazardousWasteCompliance true false = false := by decide

/- 原文
第二十五条　各级爱卫会通过监督检查和评比活动，督促各地区、各单位开展爱国卫生工作。
-/

/- 监督督促。各级爱卫会通过监督检查和评比督促地区和单位开展工作。 -/
def committeeSupervision (inspection evaluation urgesRegions urgesUnits : Bool) : Bool :=
  inspection && evaluation && urgesRegions && urgesUnits

theorem committeeSupervision_requiresInspection (evaluation regions units : Bool) :
    committeeSupervision false evaluation regions units = false := by
  rfl

example : committeeSupervision true true true true = true := by decide
example : committeeSupervision true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市爱国卫生条例»
