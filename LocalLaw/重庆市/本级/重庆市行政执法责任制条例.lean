import Std

/- 《重庆市行政执法责任制条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
-/

namespace LocalLaw.«重庆市».«本级».«重庆市行政执法责任制条例»

/- 原文
第四条　市和区县（自治县）人民政府法制工作机构在本级人民政府的领导下，负责本条例的具体实施工作，督促、检查本级人民政府所属部门及下一级人民政府建立、落实行政执法责任制工作，对不依法建立、落实行政执法责任制的有关责任人提出处分建议。
-/

/- 政府法制机构职责。市区县政府法制机构在本级领导下实施条例，督查所属部门和下一级政府，未依法建立落实时提出处分建议。 -/
def enforcementAccountabilityAgency (sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance : Bool) : Bool :=
  sameLevelGovernmentLeadership && implementsRegulation && supervisesOwnDepartments && supervisesLowerGovernments && recommendsDisciplineForNoncompliance

theorem enforcementAccountabilityAgencyIff (sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance : Bool) :
    enforcementAccountabilityAgency sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance = true ↔ sameLevelGovernmentLeadership = true ∧ implementsRegulation = true ∧ supervisesOwnDepartments = true ∧ supervisesLowerGovernments = true ∧ recommendsDisciplineForNoncompliance = true := by
  simp [enforcementAccountabilityAgency, Bool.and_eq_true, and_assoc]

example : enforcementAccountabilityAgency true true true true true = true := by decide
example : enforcementAccountabilityAgency false true true true true = false := by decide
example : enforcementAccountabilityAgency true false true true true = false := by decide
example : enforcementAccountabilityAgency true true false true true = false := by decide
example : enforcementAccountabilityAgency true true true false true = false := by decide
example : enforcementAccountabilityAgency true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市行政执法责任制条例»
