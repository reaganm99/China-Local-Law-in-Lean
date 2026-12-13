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


/- 《杭州市预防和制止家庭暴力条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-05-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市预防和制止家庭暴力条例».Extra13

/- 原文
第十三条　家庭暴力受害人可以直接或者委托他人向以下组织投诉或求助：居民委员会（社区）、村民委员会、家庭暴力行为人所在单位、乡镇（街道）综治机构、司法所；各级妇女联合会、工会、共产主义青年团、老龄工作委员会、残疾人联合会等。
家庭暴力受害人也可以直接向公安机关报案。
-/

/- 投诉求助以及报案的主体与渠道。受害人可自己或委托他人向所列组织投诉求助，也可直接向公安机关报案 -/
def domesticViolenceComplaintChannels (victim direct throughProxy listedSupportOrganization complaint helpRequest reportsToPolice : Bool) : Bool :=
  victim && ((((direct || throughProxy) && listedSupportOrganization) && (complaint || helpRequest)) || (direct && reportsToPolice))

theorem domesticViolenceComplaintChannelsBoundary :
    domesticViolenceComplaintChannels true true true true true true true = true ∧ domesticViolenceComplaintChannels false true true true true true true = false := by decide

example : domesticViolenceComplaintChannels true true true true true true true = true := by decide
example : domesticViolenceComplaintChannels false true true true true true true = false := by decide

/- 原文
第二十三条　监护人对被监护人实施家庭暴力，侵犯被监护人合法权益，经教育不予改正的，其他有监护资格的人或者单位可以向人民法院起诉要求变更监护关系，并要求监护人承担相应的法律责任。
-/

/- 家庭暴力后变更监护的诉讼条件。监护人施暴侵害被监护人权益且经教育不改，其他有监护资格者可向法院请求变更监护及追责 -/
def guardianshipModificationClaim (guardianViolenceAgainstWard infringedWardRights noCorrectionAfterEducation otherQualifiedGuardian courtClaim : Bool) : Bool :=
  guardianViolenceAgainstWard && infringedWardRights && noCorrectionAfterEducation && otherQualifiedGuardian && courtClaim

theorem guardianshipModificationClaimBoundary :
    guardianshipModificationClaim true true true true true = true ∧ guardianshipModificationClaim true true true true false = false := by decide

example : guardianshipModificationClaim true true true true true = true := by decide
example : guardianshipModificationClaim true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市预防和制止家庭暴力条例».Extra13
