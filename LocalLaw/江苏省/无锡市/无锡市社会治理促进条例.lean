import Std

/- 《无锡市社会治理促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例»

/- 原文
第四十七条　村（居）民委员会应当依法召集村（居）民会议制定或者修改自治章程、村规民约、居民公约，落实村（居）务公开等民主管理制度，涉及村（居）民利益的社会治理重大事项应当由村（居）民会议或者村（居）民代表会议讨论决定。
加强村（居）民议事会、理事会、恳谈会等议事平台建设，完善议事规则，组织村（居）民开展民主协商。
-/

/- 第一款重大事项议决。涉及村（居）民利益的社会治理重大事项应由村（居）民会议或村（居）民代表会议讨论决定。 -/
inductive DeliberationForum where
  | residentsMeeting | representativesMeeting | other
  deriving DecidableEq

def majorMatterForumComplies (majorMatter affectsResidents : Bool)
    (forum : DeliberationForum) : Prop :=
  (majorMatter = true ∧ affectsResidents = true) →
    forum = .residentsMeeting ∨ forum = .representativesMeeting

theorem majorMatterForum (forum : DeliberationForum) :
    majorMatterForumComplies true true forum ↔
      forum = .residentsMeeting ∨ forum = .representativesMeeting := by
  simp [majorMatterForumComplies]

example : majorMatterForumComplies true true .representativesMeeting := by
  unfold majorMatterForumComplies
  decide

example : ¬ majorMatterForumComplies true true .other := by
  unfold majorMatterForumComplies
  decide

/- 原文
第六十条　人民法院、人民检察院应当运用司法建议、检察建议等形式，对平安建设、案件办理中发现的普遍性、倾向性、趋势性的社会治理重点难点热点问题提出建议，督促有关单位整改或者为社会治理科学决策提供参考，有关单位应当向司法机关反馈建议处理情况。
-/

/- 处理司法建议或检察建议的反馈。有关单位处理司法机关建议后应反馈建议处理情况。 -/
def suggestionFeedbackComplies (relevantUnit receivedSuggestion feedbackSent : Bool) : Prop :=
  (relevantUnit = true ∧ receivedSuggestion = true) → feedbackSent = true

theorem missingFeedback (relevantUnit receivedSuggestion : Bool) :
    ¬ suggestionFeedbackComplies relevantUnit receivedSuggestion false ↔
      relevantUnit = true ∧ receivedSuggestion = true := by
  simp [suggestionFeedbackComplies]

example : suggestionFeedbackComplies true true true := by
  unfold suggestionFeedbackComplies
  decide

example : ¬ suggestionFeedbackComplies true true false := by
  unfold suggestionFeedbackComplies
  decide

end LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例»


/- 《无锡市社会治理促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例».Extra24

/- 原文
第二十四条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹、线上线下融合、人防物防技防结合、打防管控一体的防控格局。
-/

/- 社会治安防控原则。坚持预防为主、打防并举、专群结合与群防群治，统筹城乡和线上线下，形成多方式一体化防控。 -/
def publicSafetyGovernance (preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl : Bool) : Bool :=
  preventionFirst && preventionAndEnforcement && professionalPublicPartnership && communityParticipation && urbanRuralCoordination && onlineOfflineIntegration && coordinatesPreventionMethods && integratesEnforcementPreventionManagementAndControl

theorem publicSafetyGovernanceIff (preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl : Bool) :
    publicSafetyGovernance preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl = true ↔ preventionFirst = true ∧ preventionAndEnforcement = true ∧ professionalPublicPartnership = true ∧ communityParticipation = true ∧ urbanRuralCoordination = true ∧ onlineOfflineIntegration = true ∧ coordinatesPreventionMethods = true ∧ integratesEnforcementPreventionManagementAndControl = true := by
  simp [publicSafetyGovernance, Bool.and_eq_true, and_assoc]

example : publicSafetyGovernance true true true true true true true true = true := by decide
example : publicSafetyGovernance false true true true true true true true = false := by decide
example : publicSafetyGovernance true false true true true true true true = false := by decide
example : publicSafetyGovernance true true false true true true true true = false := by decide
example : publicSafetyGovernance true true true false true true true true = false := by decide
example : publicSafetyGovernance true true true true false true true true = false := by decide
example : publicSafetyGovernance true true true true true false true true = false := by decide
example : publicSafetyGovernance true true true true true true false true = false := by decide
example : publicSafetyGovernance true true true true true true true false = false := by decide

/- 原文
第二十六条　教育、公安、住房城乡建设、城市管理、交通运输、文广旅游、卫生健康等部门应当按照公共安全视频监控建设联网应用规范，运用物联网、大数据、人工智能等新技术，推进共享交换平台和联网共享体系建设，加强人员密集场所、重点单位、重要部位、住宅小区技防设施建设。
-/

/- 部门协同与标准合规节选。相关部门依公共安全视频监控应用规范推进建设和联网共享，对所列场所履行安全建设行政职责。 -/
def publicVideoOversightGovernance (responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories : Bool) : Bool :=
  responsibleDepartmentsParticipate && conformsToPublicSafetyStandards && promotesSharingPlatform && promotesJointSharingGovernance && coversListedSiteCategories

theorem publicVideoOversightGovernanceIff (responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories : Bool) :
    publicVideoOversightGovernance responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories = true ↔ responsibleDepartmentsParticipate = true ∧ conformsToPublicSafetyStandards = true ∧ promotesSharingPlatform = true ∧ promotesJointSharingGovernance = true ∧ coversListedSiteCategories = true := by
  simp [publicVideoOversightGovernance, Bool.and_eq_true, and_assoc]

example : publicVideoOversightGovernance true true true true true = true := by decide
example : publicVideoOversightGovernance false true true true true = false := by decide
example : publicVideoOversightGovernance true false true true true = false := by decide
example : publicVideoOversightGovernance true true false true true = false := by decide
example : publicVideoOversightGovernance true true true false true = false := by decide
example : publicVideoOversightGovernance true true true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例».Extra24
