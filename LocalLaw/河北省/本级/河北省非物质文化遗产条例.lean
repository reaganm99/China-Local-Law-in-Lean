import Std

/- 《河北省非物质文化遗产条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fc0d133d03
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
-/

namespace LocalLaw.«河北省».«本级».«河北省非物质文化遗产条例»

/- 原文
第三十八条　公民、法人或者其他组织对已列入非物质文化遗产代表性项目名录的项目持有异议，或者对认定的非物质文化遗产代表性项目的代表性传承人、保护单位持有异议的，可以向县级以上人民政府文化主管部门提出书面意见，由文化主管部门依照有关规定处理。
-/

/- 书面异议。对列入名录的项目、已认定的代表性传承人或保护单位持有异议的，公民、法人和其他组织可以向县级以上人民政府文化主管部门提出书面意见 -/
inductive Objector where
  | citizen | legalPerson | otherOrganization

structure HeritageObjections where
  listedProject : Bool
  recognizedInheritor : Bool
  recognizedProtectionUnit : Bool

def maySubmitWrittenOpinion (_ : Objector) (objections : HeritageObjections) : Bool :=
  objections.listedProject || objections.recognizedInheritor || objections.recognizedProtectionUnit

theorem legalPersonMayObjectToRecognizedInheritor (objections : HeritageObjections)
    (h : objections.recognizedInheritor = true) :
    maySubmitWrittenOpinion .legalPerson objections = true := by
  simp [maySubmitWrittenOpinion, h]

example : maySubmitWrittenOpinion .citizen ⟨false, false, true⟩ = true := by decide
example : maySubmitWrittenOpinion .otherOrganization ⟨false, false, false⟩ = false := by decide

/- 原文
第四十条　非物质文化遗产代表性项目的代表性传承人无正当理由拒不履行规定义务的，由县级以上人民政府文化主管部门取消其代表性传承人资格，重新认定该项目的代表性传承人。
-/

/- 代表性传承人资格。代表性传承人无正当理由拒不履行规定义务的，县级以上人民政府文化主管部门取消其资格并重新认定该项目的代表性传承人 -/
def mustCancelAndRecognizeReplacement
    (isRepresentativeInheritor refusesRequiredDuties hasJustification : Bool) : Bool :=
  isRepresentativeInheritor && refusesRequiredDuties && !hasJustification

theorem justifiedRefusalDoesNotTriggerReplacement
    (isRepresentativeInheritor refusesRequiredDuties : Bool) :
    mustCancelAndRecognizeReplacement isRepresentativeInheritor refusesRequiredDuties true =
      false := by
  simp [mustCancelAndRecognizeReplacement]

example : mustCancelAndRecognizeReplacement true true false = true := by decide
example : mustCancelAndRecognizeReplacement true true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省非物质文化遗产条例»
