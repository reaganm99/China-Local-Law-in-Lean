import Std

/- 《天津市平安建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-05-22
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
-/

namespace LocalLaw.«天津市».«天津市平安建设条例»

/- 原文
第二十条　鼓励公民积极参与平安建设，对平安建设工作提出意见和建议。
各级人民政府、有关部门应当拓宽公民参与平安建设工作的渠道，搭建多种形式的参与平台，健全服务诉求处理机制，对于公民反映的诉求和意见建议，应当及时受理并反馈。
-/

/- 第二款公民诉求和意见建议的办理。对公民反映的诉求或意见建议，相关政府或部门应当及时受理并反馈 -/
inductive CitizenSubmission where
  | request | suggestion | other
  deriving DecidableEq

def article20HandlingCompliant (fromCitizen : Bool) (submission : CitizenSubmission)
    (timelyAcceptance timelyFeedback : Bool) : Prop :=
  (fromCitizen = true ∧ (submission = .request ∨ submission = .suggestion)) →
    timelyAcceptance = true ∧ timelyFeedback = true

theorem citizenSuggestionRequiresFeedbackInAdditionToAcceptance :
    ¬ article20HandlingCompliant true .suggestion true false := by
  intro handling
  have feedback := (handling ⟨rfl, Or.inr rfl⟩).2
  cases feedback

example : article20HandlingCompliant true .request true true := by
  unfold article20HandlingCompliant
  decide

example : ¬ article20HandlingCompliant true .request false true := by
  unfold article20HandlingCompliant
  decide

example : article20HandlingCompliant false .request false false := by
  unfold article20HandlingCompliant
  decide

end LocalLaw.«天津市».«天津市平安建设条例»


/- 《天津市平安建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-05-22
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
-/

namespace LocalLaw.«天津市».«本级».«天津市平安建设条例».Extra21

/- 原文
第二十一条　本市加强维护国家政治安全工作体系和能力建设，严密防范和依法打击各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害国家政治安全的违法犯罪行为。
-/

/- 国家政治安全体系和依法治理。本市加强国家政治安全体系和能力建设并依法履行治理职责 -/
def municipalPoliticalSafetyGovernance (municipalResponsibility politicalSafetySystem capacityDevelopment lawfulEnforcement : Bool) : Bool :=
  municipalResponsibility && politicalSafetySystem && capacityDevelopment && lawfulEnforcement

theorem municipalPoliticalSafetyGovernanceBoundary :
    municipalPoliticalSafetyGovernance true true true true = true ∧ municipalPoliticalSafetyGovernance true true true false = false := by decide

example : municipalPoliticalSafetyGovernance true true true true = true := by decide
example : municipalPoliticalSafetyGovernance true true true false = false := by decide

/- 原文
第二十三条　本市加强反间谍安全防范工作，建设国家安全人民防线，开展反间谍安全防范宣传教育，依靠人民群众的支持，动员、组织人民群众依法防范、制止间谍行为和其他危害国家安全的行为。
-/

/- 国家安全群众教育职责。开展反间谍安全防范宣传教育并依法组织社会参与 -/
def publicNationalSecurityEducation (municipalAuthority publicEducation lawfulCommunityParticipation : Bool) : Bool :=
  municipalAuthority && publicEducation && lawfulCommunityParticipation

theorem publicNationalSecurityEducationBoundary :
    publicNationalSecurityEducation true true true = true ∧ publicNationalSecurityEducation true true false = false := by decide

example : publicNationalSecurityEducation true true true = true := by decide
example : publicNationalSecurityEducation true true false = false := by decide

/- 原文
第六十条　本市推进大数据、云计算、人工智能等信息技术与平安建设的深度融合，深化公安专业平台、公共安全视频监控系统的建设和联网应用，推进交通、警务、消防、城市管理、市场监管、安全生产、生态环保等平安建设重点领域的智能化建设，提升预测社会需求、预判社会发展、预警社会风险的智慧治理水平。
-/

/- 平安建设信息技术治理。推进信息技术同交通、消防、城管、市场和生态等公共治理协同 -/
def digitalPublicGovernance (digitalPublicSafetyProgram transport fireServices urbanManagement marketOversight environmentalProtection : Bool) : Bool :=
  digitalPublicSafetyProgram && (transport || fireServices || urbanManagement || marketOversight || environmentalProtection)

theorem digitalPublicGovernanceBoundary :
    digitalPublicGovernance true true true true true true = true ∧ digitalPublicGovernance false true true true true true = false := by decide

example : digitalPublicGovernance true true true true true true = true := by decide
example : digitalPublicGovernance false true true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市平安建设条例».Extra21
