import Std

/- 《上海市促进农业科技进步若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
-/

namespace LocalLaw.«上海市».«上海市促进农业科技进步若干规定»

/- 原文
第八条　本市建立多层次、多元化的农业科技资金投入体系，完善农业科技领域基础研究稳定支持机制，健全农业科技多元投入机制。
农业农村、科技等部门应当安排资金用于农业技术攻关、成果转化、技术推广等农业科技创新项目。
高等学校、科研机构、农业技术推广机构、农业生产经营组织和其他相关企业申报国家科技重大专项、国家重要科技计划项目且获得立项的，按照国家和本市有关规定，给予相应的支持。
-/

/- 第三款国家科技项目的相应支持。列明的主体申报国家科技重大专项或国家重要科技计划项目并取得立项的，依有关规定给予相应支持。 -/
def projectSupportTrigger (eligibleApplicant appliedMajor appliedKey approved : Bool) : Bool :=
  eligibleApplicant && (appliedMajor || appliedKey) && approved

theorem approvedMajorProjectTriggersSupport (alsoAppliedKey : Bool) :
    projectSupportTrigger true true alsoAppliedKey true = true := by
  rfl

example : projectSupportTrigger true false true true = true := by decide
example : projectSupportTrigger true true false false = false := by decide
example : projectSupportTrigger false true false true = false := by decide

end LocalLaw.«上海市».«上海市促进农业科技进步若干规定»


/- 《上海市促进农业科技进步若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
-/

namespace LocalLaw.«上海市».«本级».«上海市促进农业科技进步若干规定».Extra3

/- 原文
第三条　本市按照农业科技发展相关规划要求，深化农业科技体制机制改革，重点聚焦生物育种、生物制造、现代设施农业等领域，促进农业产业链、创新链、资金链、人才链融合发展，提升农业科技服务农业强国建设的能力，推动上海率先实现农业农村现代化。
-/

/- 规划及行政职责。按农业科技规划深化体制机制改革并推进产业、创新、资金、人才融合。 -/
def agriculturalInnovationGovernance3 (municipalProgram agriculturalDevelopmentPlanning institutionalReform coordinatesIndustryInnovationFundingTalent : Bool) : Bool := municipalProgram && agriculturalDevelopmentPlanning && institutionalReform && coordinatesIndustryInnovationFundingTalent
theorem agriculturalInnovationGovernance3Positive : agriculturalInnovationGovernance3 true true true true = true := rfl
example : agriculturalInnovationGovernance3 true true true true = true := rfl
example : agriculturalInnovationGovernance3 true false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市促进农业科技进步若干规定».Extra3
