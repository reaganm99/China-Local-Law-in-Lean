import Std

/- 《玉溪市革命遗址保护条例》
玉溪市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市革命遗址保护条例»

/- 原文
第十三条　已经公布为国家级、省级、市级文物保护单位、烈士纪念设施的革命遗址直接列入市级革命遗址保护名录。已经公布为县级文物保护单位、烈士纪念设施的革命遗址直接列入县级革命遗址保护名录。
-/

/- 已公布的革命遗址。国家级、省级、市级直接列入市级保护名录，县级直接列入县级保护名录。 -/
inductive A13Level where
  | national | provincial | municipal | county
  deriving DecidableEq
inductive A13List where
  | municipal | county
  deriving DecidableEq
def a13DirectList : A13Level → A13List
  | .county => .county
  | _ => .municipal
theorem countyDesignationListedAtCounty :
    a13DirectList .county = .county := by decide
example : a13DirectList .national = .municipal := by decide
example : a13DirectList .county ≠ .municipal := by decide

/- 原文
第十四条　其他革命遗址按照下列程序申报列入革命遗址保护名录：
（一）县级革命遗址的申报：县（市、区）人民政府文化和旅游行政部门根据革命遗址调查情况，提出县级革命遗址保护名录建议名单，经县级革命遗址保护专家咨询委员会论证，由文化和旅游行政部门会同退役军人事务行政部门、党史研究和地方志编纂机构审核后报县（市、区）人民政府核定公布，并报市人民政府备案。
（二）市级革命遗址的申报：县（市、区）人民政府从县级革命遗址保护名录中选取、提出市级革命遗址保护名录建议名单，向市人民政府文化和旅游行政部门申报，经市级革命遗址保护专家咨询委员会论证，由市人民政府文化和旅游行政部门会同退役军人事务行政部门、党史研究和地方志编纂机构审核后，报市人民政府核定公布。
鼓励单位和个人向文化和旅游行政部门或者退役军人事务行政部门推荐革命遗址。
-/

/- 其他革命遗址的申报。县级程序包含调查选址、县级论证、会同审核、县政府核定公布及市政府备案。市级程序从县级名录选取并由县政府申报，经市级论证、会同审核后报市政府核定公布。单位、个人可向文化和旅游或退役军人事务部门推荐。 -/
def a14CountyComplete (surveyProposal countyExpertReview jointReview
    countyApprovalAndPublication municipalFiling : Bool) : Bool :=
  surveyProposal && countyExpertReview && jointReview &&
    countyApprovalAndPublication && municipalFiling

def a14MunicipalComplete (countyListSelection countyApplicationToCulture
    municipalExpertReview jointReview municipalApprovalAndPublication : Bool) : Bool :=
  countyListSelection && countyApplicationToCulture && municipalExpertReview &&
    jointReview && municipalApprovalAndPublication

inductive A14Recipient where
  | cultureAndTourism | veteransAffairs | other
def a14RecommendationEncouraged : A14Recipient → Bool
  | .cultureAndTourism | .veteransAffairs => true
  | .other => false

theorem countyProcedureRequiresMunicipalFiling (filed : Bool) :
    a14CountyComplete true true true true filed = filed := by rfl
example : a14CountyComplete true true true true true = true := by decide
example : a14CountyComplete true true true true false = false := by decide
example : a14MunicipalComplete false true true true true = false := by decide
example : a14RecommendationEncouraged .veteransAffairs = true := by decide

/- 原文
第三十条　市、县（市、区）人民政府文化和旅游、退役军人事务行政部门应当会同有关部门定期对革命遗址的安全防护设施、保护状况开展检查，发现问题及时督促整改。
-/

/- 革命遗址保护状况的检查与整改。市、县（市、区）的文化和旅游及退役军人事务部门会同有关部门定期检查保护状况，发现问题时及时督促整改。 -/
def a30PreservationDutiesMet (periodicJointInspection problemFound timelyFollowUp : Bool) :
    Bool :=
  periodicJointInspection && (!problemFound || timelyFollowUp)

theorem detectedPreservationProblemRequiresFollowUp (followUp : Bool) :
    a30PreservationDutiesMet true true followUp = followUp := by rfl
example : a30PreservationDutiesMet true true true = true := by decide
example : a30PreservationDutiesMet true true false = false := by decide
example : a30PreservationDutiesMet false false false = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市革命遗址保护条例»
