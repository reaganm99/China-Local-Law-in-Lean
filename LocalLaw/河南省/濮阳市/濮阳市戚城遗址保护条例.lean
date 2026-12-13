import Std

/- 《濮阳市戚城遗址保护条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2017-08-11，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市戚城遗址保护条例»

/- 原文
第三条　戚城遗址的保护贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性、完整性。
-/

/- 遗址保护方针与目标。按保护优先、及时抢救、合理利用、加强管理和真实性、完整性六项记录落实情况。 -/
def protectionRequirements (protectionFirst rescueFirst reasonableUse strongerManagement authenticity integrity : Bool) : Bool :=
  protectionFirst && rescueFirst && reasonableUse && strongerManagement && authenticity && integrity

theorem missingIntegrityFails (protectionFirst rescueFirst reasonableUse strongerManagement authenticity : Bool) :
    protectionRequirements protectionFirst rescueFirst reasonableUse strongerManagement authenticity false = false := by
  simp [protectionRequirements]

example : protectionRequirements true true true true true true = true := by decide
example : protectionRequirements true true true true false true = false := by decide

/- 原文
第十条　在戚城遗址保护范围内，不得擅自进行与遗址保护无关的工程建设和爆破、钻探、挖掘等作业。确需进行工程建设的，必须保证遗址的安全，在选址用地时应当提前征求市文物行政部门的意见，并依法履行报批手续。
-/

/- 保护范围内确需实施工程建设的条件。确需施工的条件包括保证遗址安全、选址用地时提前征求市文物行政部门意见、依法履行报批手续。 -/
def requiredConstructionConditions (necessary sitePreserved priorConsultation approvalProcedures : Bool) : Bool :=
  necessary && sitePreserved && priorConsultation && approvalProcedures

theorem missingConsultationFails (necessary sitePreserved approvalProcedures : Bool) :
    requiredConstructionConditions necessary sitePreserved false approvalProcedures = false := by
  simp [requiredConstructionConditions]

example : requiredConstructionConditions true true true true = true := by decide
example : requiredConstructionConditions true true true false = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市戚城遗址保护条例»
