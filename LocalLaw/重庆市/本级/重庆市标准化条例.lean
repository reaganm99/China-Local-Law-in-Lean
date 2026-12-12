import Std

/- 《重庆市标准化条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
-/

namespace LocalLaw.«重庆市».«重庆市标准化条例»

/- 原文
第十一条　为满足地方自然条件、风俗习惯等特殊技术要求，市标准化行政主管部门可以在农业、工业、服务业以及社会事业等领域制定地方标准。
对暂不具备制定地方标准条件，又需要统一技术要求的，市标准化行政主管部门可以组织制定地方标准化指导性技术文件。地方标准化指导性技术文件有效期最长不超过五年，制定程序适用本条例规定的地方标准制定程序。
-/

/- 地方标准化指导性技术文件。暂不具备制定地方标准条件且需要统一技术要求时，可以制定指导性技术文件，期限最长五年，并适用地方标准制定程序。 -/
def technicalGuidanceOk (readyForStandard mustUnify followsStandardProcedure : Bool) (years : Nat) : Bool :=
  !readyForStandard && mustUnify && followsStandardProcedure && decide (years ≤ 5)

theorem guidanceOverFiveYearsFails (years : Nat) (h : 5 < years) :
    technicalGuidanceOk false true true years = false := by
  simp [technicalGuidanceOk, Nat.not_le_of_lt h]

example : technicalGuidanceOk false true true 5 = true := by decide
example : technicalGuidanceOk false true true 6 = false := by decide
example : technicalGuidanceOk true true true 5 = false := by decide

/- 原文
第十三条　市标准化行政主管部门应当每年公开征集地方标准立项建议。市有关行政主管部门应当按照市标准化行政主管部门征集地方标准立项建议的要求，汇总研究本部门、本行业的立项建议并向市标准化行政主管部门提出地方标准立项申请。市标准化行政主管部门应当组织开展立项论证，编制地方标准制定计划，并向社会公布。
为保障重大公共利益或者应对突发事件，需要及时出台地方标准的，可以快速立项，优先制定。
-/

/- 地方标准快速立项。为保障重大公共利益或应对突发事件而需要及时出台地方标准时，可以快速立项、优先制定。 -/
def fastTrackEligible (majorPublicInterest emergency urgent : Bool) : Bool :=
  urgent && (majorPublicInterest || emergency)

theorem fastTrackRequiresUrgency (majorPublicInterest emergency : Bool) :
    fastTrackEligible majorPublicInterest emergency false = false := by
  simp [fastTrackEligible]

example : fastTrackEligible true false true = true := by decide
example : fastTrackEligible false true false = false := by decide
example : fastTrackEligible false false true = false := by decide

/- 原文
第二十四条　市标准化行政主管部门应当根据地方标准信息反馈和评估情况组织对地方标准进行复审，复审周期不超过五年。市有关行政主管部门应当在本部门、本行业地方标准复审周期届满前六个月内将复审报告送市标准化行政主管部门。
市标准化行政主管部门应当根据复审报告作出地方标准继续有效、修订或者废止的复审结论，对继续有效和需要废止的，应当及时公告；对需要修订的，应当及时组织修订。
-/

/- 地方标准复审结论。继续有效或废止的结论应及时公告，需要修订的结论应及时组织修订。 -/
inductive ReviewOutcome where
  | retained
  | revised
  | repealed

def reviewFollowUpOk (outcome : ReviewOutcome) (promptAnnouncement promptRevision : Bool) : Bool :=
  match outcome with
  | .retained => promptAnnouncement
  | .revised => promptRevision
  | .repealed => promptAnnouncement

theorem revisionRequiresTimelyOrganization (announcement revision : Bool) :
    reviewFollowUpOk .revised announcement revision = revision := rfl

example : reviewFollowUpOk .repealed true false = true := by decide
example : reviewFollowUpOk .revised true false = false := by decide
example : reviewFollowUpOk .revised false true = true := by decide

/- 原文
第二十六条　企业应当公开其执行的产品或者服务标准的编号和名称；企业执行自行制定的企业标准的，应当通过标准信息公共服务平台公开产品、服务的功能指标，产品的性能指标，产品抽样方法、检验方法及判定规则。
企业应当按照其自我声明公开的执行标准组织生产经营活动，其生产的产品、提供的服务应当符合执行标准的技术要求。
-/

/- 企业执行标准公开。企业均应公开执行标准的编号和名称，执行自行制定的企业标准时还应在规定平台公开适用的指标和方法。 -/
def productStandardDisclosureOk (ownStandard number name viaPlatform functions performance sampling inspection decisionRules : Bool) : Bool :=
  number && name &&
    (!ownStandard || (viaPlatform && functions && performance && sampling && inspection && decisionRules))

theorem ownProductStandardNeedsSampling :
    productStandardDisclosureOk true true true true true true false true true = false := by decide

example : productStandardDisclosureOk true true true true true true true true true = true := by decide
example : productStandardDisclosureOk false true true false false false false false false = true := by decide
example : productStandardDisclosureOk true true true false true true true true true = false := by decide

end LocalLaw.«重庆市».«重庆市标准化条例»
