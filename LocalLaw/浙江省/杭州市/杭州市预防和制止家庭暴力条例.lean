import Std

/- 《杭州市预防和制止家庭暴力条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-05-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市预防和制止家庭暴力条例»

/- 原文
第二十四条　家庭暴力受害人及其委托代理人在收集家庭暴力情况证明时,有关组织应当给予支持和帮助。
-/

/- 证据收集协助。受害人或其委托代理人收集家庭暴力情况证明时，有关组织应给予支持和帮助 -/
def evidenceAssistanceRequired
    (relevantOrganization collectingEvidence victim authorizedRepresentative : Bool) : Bool :=
  relevantOrganization && collectingEvidence && (victim || authorizedRepresentative)

theorem authorizedRepresentativeTriggersAssistance :
    evidenceAssistanceRequired true true false true = true := by decide

example : evidenceAssistanceRequired true true true false = true := by decide
example : evidenceAssistanceRequired true false false true = false := by decide
example : evidenceAssistanceRequired false true true false = false := by decide

/- 原文
第二十五条　有关组织及其工作人员在处理家庭暴力案件及其相关事务时，对涉及的个人隐私，应当依法予以保密和保护。
-/

/- 案件及相关事务中的个人隐私。有关组织及其工作人员处理家庭暴力案件或相关事务时，应依法保密并保护所涉及的个人隐私 -/
def privacyDutyApplies
    (relevantOrganization relevantStaff handlingCase handlingRelatedMatter involvesPersonalPrivacy : Bool) : Bool :=
  (relevantOrganization || relevantStaff) &&
    (handlingCase || handlingRelatedMatter) && involvesPersonalPrivacy

theorem relatedMatterTriggersPrivacyDuty :
    privacyDutyApplies false true false true true = true := by decide

example : privacyDutyApplies true false true false true = true := by decide
example : privacyDutyApplies false true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市预防和制止家庭暴力条例»
