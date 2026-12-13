import Std

/- 《上海市无障碍环境建设条例》
上海市人民代表大会 · 索引公布日 2023-01-15，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
-/

namespace LocalLaw.«上海市».«本级».«上海市无障碍环境建设条例»

/- 原文
第十六条　本市将无障碍环境建设纳入文明城区、文明社区、文明村镇、文明单位、文明校园和文明行业等的创建、评定活动。
-/

/- 全文。无障碍建设纳入列举的文明创建与评定。 -/
def accessibilityAssessment16 (accessibilityConstruction civilDistrict civilCommunity civilVillage civilUnit civilCampus civilIndustry : Bool) : Bool := accessibilityConstruction && (civilDistrict || civilCommunity || civilVillage || civilUnit || civilCampus || civilIndustry)
theorem accessibilityAssessment16Positive : accessibilityAssessment16 true false false false false true false = true := rfl
example : accessibilityAssessment16 true false false false false true false = true := rfl
example : accessibilityAssessment16 false false false false false true false = false := rfl

/- 原文
第七十八条　违反本条例规定的行为，除依法追究相应法律责任外，相关部门还应当按照规定将违法行为的失信信息向市公共信用信息服务平台归集，并依照有关规定进行惩戒。
-/

/- 全文。有关部门按规定归集违法失信信息至市平台并惩戒。 -/
def accessibilityCreditConsequences78 (breach competentDepartment cityCreditPlatform lawfulSanction : Bool) : Bool := breach && competentDepartment && cityCreditPlatform && lawfulSanction
theorem accessibilityCreditConsequences78Positive : accessibilityCreditConsequences78 true true true true = true := rfl
example : accessibilityCreditConsequences78 true true true true = true := rfl
example : accessibilityCreditConsequences78 true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市无障碍环境建设条例»
