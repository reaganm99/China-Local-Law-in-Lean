import Std

/- 《浙江省“千万工程”条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-11-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
-/

namespace LocalLaw.«浙江省».«本级».«浙江省“千万工程”条例»

/- 原文
第八条　省、设区的市、县（市、区）、乡镇（街道）、村主要负责人对本区域实施“千万工程”工作全面负责。
省、设区的市、县（市、区）应当健全实施“千万工程”工作协调机制，强化资源整合和督促落实，研究解决重大事项和重大问题。
-/

/- 各层级主要负责人及工作协调机制。五个层级的主要负责人全面负责，省、设区市和县级还须健全工作协调机制。 -/
inductive WorkTier where
  | province | prefecture | county | township | village

def workDuties : WorkTier → Bool × Bool
  | .province | .prefecture | .county => (true, true)
  | .township | .village => (true, false)

theorem coordinationImpliesLeadResponsibility (tier : WorkTier)
    (_h : (workDuties tier).2 = true) : (workDuties tier).1 = true := by
  cases tier <;> rfl

example : workDuties .county = (true, true) := rfl
example : workDuties .village = (true, false) := rfl

/- 原文
第十四条　各级人民政府依法向本级人民代表大会或者其常务委员会、上一级人民政府报告乡村振兴促进工作情况时，应当将实施“千万工程”工作情况作为报告的重要事项。
-/

/- 各级政府依法作出的乡村振兴促进工作报告。在向本级人大或其常委会或者上一级政府依法报告乡村振兴促进工作时，须将工程实施情况作为重要事项。 -/
inductive ReportRecipient where
  | sameLevelCongress | sameLevelStandingCommittee | higherGovernment | other

def requiresProjectReport (statutoryRevitalizationReport : Bool) :
    ReportRecipient → Bool
  | .sameLevelCongress | .sameLevelStandingCommittee | .higherGovernment =>
    statutoryRevitalizationReport
  | .other => false

theorem standingCommitteeReportIncludesProject :
    requiresProjectReport true .sameLevelStandingCommittee = true := rfl

example : requiresProjectReport true .higherGovernment = true := rfl
example : requiresProjectReport true .other = false := rfl
example : requiresProjectReport false .sameLevelCongress = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省“千万工程”条例»
