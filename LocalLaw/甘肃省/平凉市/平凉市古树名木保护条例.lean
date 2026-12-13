import Std

/- 《平凉市古树名木保护条例》
平凉市人民代表大会常务委员会 · 索引公布日 2022-08-01，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市古树名木保护条例»

/- 原文
第四条　古树名木保护坚持全面保护、政府主导、属地管理、原地保护、科学管护、社会参与的原则。
-/

/- 保护原则中的属地与原地。古树名木保护坚持属地管理与原地保护。 -/
def meetsLocalTreeProtectionPrinciplesRule (territorialManagement inPlaceProtection : Bool) : Bool :=
  territorialManagement && inPlaceProtection

theorem meetsLocalTreeProtectionPrinciples (inPlaceProtection : Bool) : meetsLocalTreeProtectionPrinciplesRule false inPlaceProtection = false := by rfl

example : meetsLocalTreeProtectionPrinciplesRule true true = true := by decide
example : meetsLocalTreeProtectionPrinciplesRule false true = false := by decide

/- 原文
第七条　乡（镇）人民政府、街道办事处和村（居）民委员会在县（市、区）人民政府及其有关部门的指导下，依法协助做好本行政区域内古树名木保护管理工作。
-/

/- 基层组织协助。乡镇、街道及村居组织在县级政府及部门指导下依法协助辖区保护。 -/
def meetsLocalTreeAssistanceRuleRule (countyGuidance localLawfulAssistance : Bool) : Bool :=
  countyGuidance && localLawfulAssistance

theorem meetsLocalTreeAssistanceRule (localLawfulAssistance : Bool) : meetsLocalTreeAssistanceRuleRule false localLawfulAssistance = false := by rfl

example : meetsLocalTreeAssistanceRuleRule true true = true := by decide
example : meetsLocalTreeAssistanceRuleRule false true = false := by decide

/- 原文
第二十一条　日常养护责任人应当做好松土、浇水、施肥和防治病虫害等养护工作，并在古树名木行政主管部门的指导下采取措施，防止自然灾害对古树名木造成损害。
古树名木受到损毁或者生长异常的，日常养护责任人应当及时报告县（市、区）古树名木行政主管部门。古树名木行政主管部门接到报告后应当及时组织专业技术人员采取抢救、复壮等处理措施。
-/

/- 日常养护责任人的报告条件。古树名木受损或生长异常时及时报告县级主管部门。 -/
def needsTreeConditionReportRule (damaged abnormalGrowth : Bool) : Bool :=
  damaged || abnormalGrowth

theorem needsTreeConditionReport (abnormalGrowth : Bool) : needsTreeConditionReportRule true abnormalGrowth = true := by rfl

example : needsTreeConditionReportRule false true = true := by decide
example : needsTreeConditionReportRule false false = false := by decide

/- 原文
第二十七条　禁止移植古树名木，但有下列情形的除外：
（一）古树名木的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除隐患的；
（二）原生长环境不适宜古树名木继续生长可能导致死亡的；
（三）因实施重点工程建设项目，确实无法避让或无法进行有效保护的；
（四）法律、法规规定的其他情形。
-/

/- 移植禁令的所列情形例外。隐患采取防护措施后仍无法消除，或原生环境不适宜并可能导致死亡的，属于移植禁令例外。 -/
def hasSelectedTransplantExceptionRule (unresolvedPublicHazard unsuitableHabitatRisksDeath : Bool) : Bool :=
  unresolvedPublicHazard || unsuitableHabitatRisksDeath

theorem hasSelectedTransplantException (unsuitableHabitatRisksDeath : Bool) : hasSelectedTransplantExceptionRule true unsuitableHabitatRisksDeath = true := by rfl

example : hasSelectedTransplantExceptionRule false true = true := by decide
example : hasSelectedTransplantExceptionRule false false = false := by decide

/- 原文
第二十八条　禁止砍伐古树名木，但有下列情形的除外：
（一）符合本条例第二十七条第一项、第三项的规定，且树种生物学特性特殊，现有技术手段不能移植成活的；
（二）感染传播性有害生物，且不可防治的；
（三）法律、法规规定的其他情形。
-/

/- 砍伐禁令的第一项例外。符合前条第一项或者第三项，且树种特殊而现有技术不能移植成活的，为砍伐禁令例外。 -/
def hasFirstFellingExceptionRule (specifiedTransplantGround specialSpeciesCannotSurviveTransplant : Bool) : Bool :=
  specifiedTransplantGround && specialSpeciesCannotSurviveTransplant

theorem hasFirstFellingException (specialSpeciesCannotSurviveTransplant : Bool) : hasFirstFellingExceptionRule false specialSpeciesCannotSurviveTransplant = false := by rfl

example : hasFirstFellingExceptionRule true true = true := by decide
example : hasFirstFellingExceptionRule false true = false := by decide

end LocalLaw.«甘肃省».«平凉市».«平凉市古树名木保护条例»
