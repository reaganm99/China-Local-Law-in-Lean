import Std

/- 《内蒙古自治区河湖保护和管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区河湖保护和管理条例»

/- 原文
第二十九条　总河湖长可以对未履行职责或者履行职责不力的本级河湖长及河湖长制成员单位责任人、下一级总河湖长进行约谈，提出限期整改要求。
河湖长可以对未履行职责或者履行职责不力的本级河湖长制成员单位责任人、下一级河湖长进行约谈，提出限期整改要求。
-/

/- 总河湖长及河湖长的约谈权限。对象须未履行职责或履职不力，并须符合约谈者对应的本级或下一级职务范围。 -/
inductive InterviewTarget where
  | sameLevelChief | sameLevelMemberOfficer | nextLevelGeneral | nextLevelChief

def mayInterview (generalChief failedDuty poorPerformance : Bool) (target : InterviewTarget) : Bool :=
  (failedDuty || poorPerformance) &&
    (match target with
     | .sameLevelChief | .nextLevelGeneral => generalChief
     | .sameLevelMemberOfficer => true
     | .nextLevelChief => !generalChief)

theorem ordinaryChiefMayInterviewNextChief (failedDuty poorPerformance : Bool) :
    mayInterview false failedDuty poorPerformance .nextLevelChief = true ↔
      failedDuty = true ∨ poorPerformance = true := by
  cases failedDuty <;> cases poorPerformance <;> decide

example : mayInterview true true false .nextLevelGeneral = true := by decide
example : mayInterview false true false .nextLevelGeneral = false := by decide

/- 原文
第三十条　旗县级以上河湖长按照日常考核与年度考核相结合的方式，负责组织对下一级河湖长制落实情况和下一级河湖长履职情况进行考核，考核结果作为党政领导干部综合考核评价的重要依据。
-/

/- 旗县级以上河湖长组织考核。应当结合日常考核和年度考核，对下一级河湖长制落实情况和下一级河湖长履职情况进行考核。 -/
def assessmentRequirements (countyOrAbove routine annual implementation duties : Bool) : Bool :=
  !countyOrAbove || (routine && annual && implementation && duties)

theorem assessmentRequirementsIff (routine annual implementation duties : Bool) :
    assessmentRequirements true routine annual implementation duties = true ↔
      routine = true ∧ annual = true ∧ implementation = true ∧ duties = true := by
  cases routine <;> cases annual <;> cases implementation <;> cases duties <;> decide

example : assessmentRequirements true true true true true = true := by decide
example : assessmentRequirements true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区河湖保护和管理条例»
